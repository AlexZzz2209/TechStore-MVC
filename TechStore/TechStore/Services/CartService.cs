using System.Text.Json;
using Microsoft.EntityFrameworkCore;
using TechStore.Data;
using TechStore.ViewModels;

namespace TechStore.Services;

public class CartService : ICartService
{
    private const string CartSessionKey = "TechStore_Cart";
    private readonly IHttpContextAccessor _httpContextAccessor;
    private readonly TechStoreDbContext _context;

    public CartService(IHttpContextAccessor httpContextAccessor, TechStoreDbContext context)
    {
        _httpContextAccessor = httpContextAccessor;
        _context = context;
    }

    private ISession Session => _httpContextAccessor.HttpContext?.Session 
        ?? throw new InvalidOperationException("Không thể truy cập Session hiện tại.");

    public List<CartItemVM> GetCart()
    {
        var sessionData = Session.GetString(CartSessionKey);
        if (string.IsNullOrWhiteSpace(sessionData))
        {
            return new List<CartItemVM>();
        }

        try
        {
            return JsonSerializer.Deserialize<List<CartItemVM>>(sessionData) ?? new List<CartItemVM>();
        }
        catch
        {
            return new List<CartItemVM>();
        }
    }

    private void SaveCart(List<CartItemVM> cart)
    {
        var json = JsonSerializer.Serialize(cart);
        Session.SetString(CartSessionKey, json);
    }

    public async Task<(bool Success, string Message, int TotalCount)> AddToCartAsync(int variantId, int quantity = 1)
    {
        if (quantity <= 0) quantity = 1;

        var variant = await _context.ProductVariants
            .AsNoTracking()
            .Include(v => v.Product)
            .FirstOrDefaultAsync(v => v.VariantId == variantId && v.IsActive);

        if (variant == null)
        {
            return (false, "Không tìm thấy thông tin sản phẩm yêu cầu hoặc sản phẩm đã ngừng kinh doanh.", GetCartCount());
        }

        if (variant.StockQuantity <= 0)
        {
            return (false, "Biến thể sản phẩm này hiện đã hết hàng trong kho.", GetCartCount());
        }

        var cart = GetCart();
        var existingItem = cart.FirstOrDefault(i => i.VariantId == variantId);

        if (existingItem != null)
        {
            var requestedTotal = existingItem.Quantity + quantity;
            if (requestedTotal > variant.StockQuantity)
            {
                existingItem.Quantity = variant.StockQuantity;
                SaveCart(cart);
                return (true, $"Đã cập nhật số lượng đến mức tối đa có trong kho ({variant.StockQuantity} sản phẩm).", GetCartCount());
            }

            existingItem.Quantity = requestedTotal;
        }
        else
        {
            var variantTitle = !string.IsNullOrWhiteSpace(variant.Color) && !string.IsNullOrWhiteSpace(variant.Configuration)
                ? $"{variant.Color} - {variant.Configuration}"
                : (!string.IsNullOrWhiteSpace(variant.Configuration) ? variant.Configuration : (variant.Color ?? variant.Sku));

            cart.Add(new CartItemVM
            {
                VariantId = variant.VariantId,
                ProductId = variant.ProductId,
                ProductName = variant.Product.ProductName,
                VariantTitle = variantTitle,
                ImageUrl = !string.IsNullOrWhiteSpace(variant.ImageUrl) ? variant.ImageUrl : variant.Product.MainImageUrl,
                Price = variant.Price,
                Quantity = Math.Min(quantity, variant.StockQuantity),
                StockQuantity = variant.StockQuantity
            });
        }

        SaveCart(cart);
        return (true, $"Đã thêm {quantity} sản phẩm \"{variant.Product.ProductName}\" vào giỏ hàng!", GetCartCount());
    }

    public async Task<(bool Success, string Message, int NewQuantity, decimal ItemSubTotal, decimal CartTotal, int CartCount)> UpdateQuantityAsync(int variantId, int quantity)
    {
        var cart = GetCart();
        var item = cart.FirstOrDefault(i => i.VariantId == variantId);

        if (item == null)
        {
            return (false, "Sản phẩm không có trong giỏ hàng.", 0, 0, GetCartTotal(), GetCartCount());
        }

        if (quantity <= 0)
        {
            cart.Remove(item);
            SaveCart(cart);
            return (true, "Đã xóa sản phẩm khỏi giỏ hàng.", 0, 0, GetCartTotal(), GetCartCount());
        }

        // Kiểm tra tồn kho mới nhất từ Database
        var variant = await _context.ProductVariants
            .AsNoTracking()
            .FirstOrDefaultAsync(v => v.VariantId == variantId && v.IsActive);

        if (variant == null)
        {
            cart.Remove(item);
            SaveCart(cart);
            return (false, "Sản phẩm không còn khả dụng và đã được xóa khỏi giỏ.", 0, 0, GetCartTotal(), GetCartCount());
        }

        int targetQuantity = quantity;
        string message = "Cập nhật số lượng thành công.";

        if (targetQuantity > variant.StockQuantity)
        {
            targetQuantity = variant.StockQuantity;
            message = $"Số lượng yêu cầu vượt quá kho hàng. Hệ thống đã đặt về mức tối đa ({variant.StockQuantity} sản phẩm).";
        }

        item.Quantity = targetQuantity;
        item.StockQuantity = variant.StockQuantity;
        item.Price = variant.Price; // Đồng bộ giá mới nhất nếu có thay đổi

        SaveCart(cart);

        return (true, message, item.Quantity, item.SubTotal, cart.Sum(i => i.SubTotal), cart.Sum(i => i.Quantity));
    }

    public (bool Success, string Message, decimal CartTotal, int CartCount) RemoveItem(int variantId)
    {
        var cart = GetCart();
        var item = cart.FirstOrDefault(i => i.VariantId == variantId);

        if (item != null)
        {
            cart.Remove(item);
            SaveCart(cart);
            return (true, $"Đã xóa \"{item.ProductName}\" khỏi giỏ hàng.", cart.Sum(i => i.SubTotal), cart.Sum(i => i.Quantity));
        }

        return (false, "Sản phẩm không tồn tại trong giỏ hàng.", cart.Sum(i => i.SubTotal), cart.Sum(i => i.Quantity));
    }

    public void ClearCart()
    {
        Session.Remove(CartSessionKey);
    }

    public int GetCartCount()
    {
        return GetCart().Sum(i => i.Quantity);
    }

    public decimal GetCartTotal()
    {
        return GetCart().Sum(i => i.SubTotal);
    }
}
