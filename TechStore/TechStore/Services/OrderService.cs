using Microsoft.EntityFrameworkCore;
using TechStore.Data;
using TechStore.Models;
using TechStore.ViewModels;

namespace TechStore.Services;

public class OrderService : IOrderService
{
    private readonly TechStoreDbContext _context;
    private readonly ILogger<OrderService> _logger;

    public OrderService(TechStoreDbContext context, ILogger<OrderService> logger)
    {
        _context = context;
        _logger = logger;
    }

    public async Task<(bool Success, string? ErrorMessage, Order? Order)> CreateOrderAsync(int? userId, CheckoutVM model, List<CartItemVM> cartItems)
    {
        if (cartItems == null || !cartItems.Any())
        {
            return (false, "Giỏ hàng của bạn đang trống, không thể tiến hành đặt hàng.", null);
        }

        // Bắt đầu Transaction của Entity Framework Core
        await using var transaction = await _context.Database.BeginTransactionAsync();
        try
        {
            // 1. Kiểm tra tồn kho từng sản phẩm và trừ số lượng
            var variantIds = cartItems.Select(i => i.VariantId).Distinct().ToList();
            var variants = await _context.ProductVariants
                .Where(v => variantIds.Contains(v.VariantId))
                .ToListAsync();

            decimal calculatedTotal = 0;

            foreach (var item in cartItems)
            {
                var variant = variants.FirstOrDefault(v => v.VariantId == item.VariantId);
                if (variant == null || !variant.IsActive)
                {
                    await transaction.RollbackAsync();
                    return (false, $"Sản phẩm \"{item.ProductName}\" ({item.VariantTitle}) không tồn tại hoặc đã ngừng kinh doanh.", null);
                }

                if (variant.StockQuantity < item.Quantity)
                {
                    await transaction.RollbackAsync();
                    return (false, $"Sản phẩm \"{item.ProductName}\" ({item.VariantTitle}) trong kho chỉ còn {variant.StockQuantity} sản phẩm, không đủ đáp ứng số lượng bạn đặt ({item.Quantity}).", null);
                }

                // Trừ tồn kho đồng bộ
                variant.StockQuantity -= item.Quantity;
                calculatedTotal += variant.Price * item.Quantity;
            }

            // 2. Tạo mã đơn hàng duy nhất (Unique Order Code)
            string orderCode;
            int retryCount = 0;
            do
            {
                var timestamp = DateTime.Now.ToString("yyMMddHHmmss");
                var randomSuffix = Random.Shared.Next(100, 999);
                orderCode = $"TS{timestamp}{randomSuffix}";
                retryCount++;
            } while (await _context.Orders.AnyAsync(o => o.OrderCode == orderCode) && retryCount < 5);

            // 3. Khởi tạo bản ghi Order
            var order = new Order
            {
                OrderCode = orderCode,
                UserId = userId,
                CustomerName = model.CustomerName.Trim(),
                CustomerEmail = model.CustomerEmail.Trim(),
                CustomerPhone = model.CustomerPhone.Trim(),
                ShippingAddress = model.ShippingAddress.Trim(),
                Note = string.IsNullOrWhiteSpace(model.Note) ? null : model.Note.Trim(),
                TotalAmount = calculatedTotal,
                PaymentMethod = model.PaymentMethod,
                PaymentStatus = "Pending",
                OrderStatus = "Pending",
                CreatedAt = DateTime.UtcNow
            };

            _context.Orders.Add(order);
            await _context.SaveChangesAsync();

            // 4. Lưu danh sách OrderDetails
            // Lưu ý: Không gán SubTotal vì là cột tính toán tự động (Computed Column) trong SQL Server
            foreach (var item in cartItems)
            {
                var orderDetail = new OrderDetail
                {
                    OrderId = order.OrderId,
                    VariantId = item.VariantId,
                    ProductName = item.ProductName,
                    VariantInfo = item.VariantTitle,
                    UnitPrice = item.Price,
                    Quantity = item.Quantity
                };
                _context.OrderDetails.Add(orderDetail);
            }

            await _context.SaveChangesAsync();

            // 5. Xác nhận commit giao dịch Transaction
            await transaction.CommitAsync();

            _logger.LogInformation("Tạo đơn hàng thành công: Mã {OrderCode}, Khách hàng {CustomerName}, Tổng tiền: {TotalAmount}đ", 
                order.OrderCode, order.CustomerName, order.TotalAmount);

            return (true, null, order);
        }
        catch (Exception ex)
        {
            await transaction.RollbackAsync();
            _logger.LogError(ex, "Lỗi xảy ra trong quá trình xử lý giao dịch đặt hàng.");
            return (false, "Đã xảy ra sự cố trong quá trình tạo đơn hàng. Vui lòng thử lại sau ít phút.", null);
        }
    }

    public async Task<OrderSuccessVM?> GetOrderSuccessVMAsync(int orderId, int? userId = null)
    {
        var query = _context.Orders
            .AsNoTracking()
            .Include(o => o.OrderDetails)
            .Where(o => o.OrderId == orderId);

        if (userId.HasValue)
        {
            query = query.Where(o => o.UserId == userId.Value);
        }

        var order = await query.FirstOrDefaultAsync();
        if (order == null)
        {
            return null;
        }

        var amountLong = (long)order.TotalAmount;
        var encodedAddInfo = Uri.EscapeDataString(order.OrderCode);
        var vietQrUrl = $"https://img.vietqr.io/image/MB-7922092007-compact2.png?amount={amountLong}&addInfo={encodedAddInfo}&accountName=NGUYEN%20TRONG%20TOAN";

        return new OrderSuccessVM
        {
            OrderId = order.OrderId,
            OrderCode = order.OrderCode,
            CustomerName = order.CustomerName,
            CustomerEmail = order.CustomerEmail,
            CustomerPhone = order.CustomerPhone,
            ShippingAddress = order.ShippingAddress,
            Note = order.Note,
            TotalAmount = order.TotalAmount,
            PaymentMethod = order.PaymentMethod,
            PaymentStatus = order.PaymentStatus,
            OrderStatus = order.OrderStatus,
            CreatedAt = order.CreatedAt,
            VietQrUrl = vietQrUrl,
            BankName = "MB Bank (Ngân hàng Quân Đội)",
            BankAccount = "7922092007",
            AccountHolder = "NGUYEN TRONG TOAN",
            Items = order.OrderDetails.Select(d => new UserOrderDetailItemVM
            {
                ProductName = d.ProductName,
                VariantInfo = d.VariantInfo,
                UnitPrice = d.UnitPrice,
                Quantity = d.Quantity
            }).ToList()
        };
    }

    public async Task<List<UserOrderVM>> GetUserOrdersAsync(int userId)
    {
        var orders = await _context.Orders
            .AsNoTracking()
            .Where(o => o.UserId == userId)
            .Include(o => o.OrderDetails)
            .OrderByDescending(o => o.CreatedAt)
            .ToListAsync();

        return orders.Select(o => new UserOrderVM
        {
            OrderId = o.OrderId,
            OrderCode = o.OrderCode,
            CreatedAt = o.CreatedAt,
            TotalAmount = o.TotalAmount,
            PaymentMethod = o.PaymentMethod,
            PaymentStatus = o.PaymentStatus,
            OrderStatus = o.OrderStatus,
            ShippingAddress = o.ShippingAddress,
            Items = o.OrderDetails.Select(d => new UserOrderDetailItemVM
            {
                ProductName = d.ProductName,
                VariantInfo = d.VariantInfo,
                UnitPrice = d.UnitPrice,
                Quantity = d.Quantity
            }).ToList()
        }).ToList();
    }
}
