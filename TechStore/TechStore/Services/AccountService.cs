using Microsoft.EntityFrameworkCore;
using TechStore.Data;
using TechStore.Models;
using TechStore.ViewModels;

namespace TechStore.Services;

public class AccountService : IAccountService
{
    private readonly TechStoreDbContext _context;

    public AccountService(TechStoreDbContext context)
    {
        _context = context;
    }

    public async Task<(bool Success, string? ErrorMessage, User? User)> RegisterAsync(RegisterVM model)
    {
        var normalizedEmail = model.Email.Trim().ToLower();

        // 1. Kiểm tra Email đã tồn tại chưa
        var emailExists = await _context.Users
            .AsNoTracking()
            .AnyAsync(u => u.Email.ToLower() == normalizedEmail);

        if (emailExists)
        {
            return (false, "Email này đã được đăng ký trong hệ thống. Vui lòng đăng nhập hoặc dùng email khác.", null);
        }

        // 2. Băm mật khẩu an toàn bằng BCrypt
        var hashedPassword = BCrypt.Net.BCrypt.HashPassword(model.Password);

        // 3. Khởi tạo đối tượng User mới với Role = "Customer"
        var user = new User
        {
            FullName = model.FullName.Trim(),
            Email = normalizedEmail,
            PasswordHash = hashedPassword,
            PhoneNumber = string.IsNullOrWhiteSpace(model.PhoneNumber) ? null : model.PhoneNumber.Trim(),
            Address = string.IsNullOrWhiteSpace(model.Address) ? null : model.Address.Trim(),
            Role = "Customer",
            IsActive = true,
            CreatedAt = DateTime.UtcNow
        };

        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        return (true, null, user);
    }

    public async Task<(bool Success, string? ErrorMessage, User? User)> LoginAsync(LoginVM model)
    {
        var normalizedEmail = model.Email.Trim().ToLower();

        // 1. Tìm người dùng theo Email
        var user = await _context.Users
            .FirstOrDefaultAsync(u => u.Email.ToLower() == normalizedEmail);

        if (user == null)
        {
            return (false, "Email hoặc mật khẩu không chính xác.", null);
        }

        // 2. Kiểm tra tài khoản có đang hoạt động không
        if (!user.IsActive)
        {
            return (false, "Tài khoản của bạn đã bị tạm khóa. Vui lòng liên hệ ban quản trị để được hỗ trợ.", null);
        }

        // 3. Kiểm tra tính hợp lệ của mật khẩu
        bool isPasswordValid = false;
        try
        {
            isPasswordValid = BCrypt.Net.BCrypt.Verify(model.Password, user.PasswordHash);
        }
        catch
        {
            // Dự phòng trường hợp dữ liệu mẫu mật khẩu chưa được băm đúng chuẩn BCrypt
            isPasswordValid = (user.PasswordHash == model.Password);
        }

        if (!isPasswordValid)
        {
            return (false, "Email hoặc mật khẩu không chính xác.", null);
        }

        return (true, null, user);
    }

    public async Task<User?> GetUserByIdAsync(int userId)
    {
        return await _context.Users
            .AsNoTracking()
            .FirstOrDefaultAsync(u => u.UserId == userId);
    }

    public async Task<List<UserOrderVM>> GetOrderHistoryAsync(int userId)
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
