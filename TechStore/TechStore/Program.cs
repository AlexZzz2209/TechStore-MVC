using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.EntityFrameworkCore;
using TechStore.Data;
using TechStore.Services;

var builder = WebApplication.CreateBuilder(args);

// 1. Cấu hình chuỗi kết nối Database & Đăng ký DbContext
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? throw new InvalidOperationException("Không tìm thấy chuỗi kết nối 'DefaultConnection' trong appsettings.json.");

builder.Services.AddDbContext<TechStoreDbContext>(options =>
    options.UseSqlServer(connectionString));

// 2. Cấu hình HttpContextAccessor & Session (Lưu trữ giỏ hàng, thông tin phiên)
builder.Services.AddHttpContextAccessor();
builder.Services.AddDistributedMemoryCache();

// Cấu hình Data Protection lưu key trong workspace
var keysFolder = Path.Combine(builder.Environment.ContentRootPath, "App_Data", "DataProtectionKeys");
builder.Services.AddDataProtection()
    .PersistKeysToFileSystem(new DirectoryInfo(keysFolder));

builder.Services.AddSession(options =>
{
    options.IdleTimeout = TimeSpan.FromHours(2); // Thời gian chờ phiên làm việc 2 tiếng
    options.Cookie.HttpOnly = true;              // Bảo mật chống XSS
    options.Cookie.IsEssential = true;           // Đảm bảo hoạt động kể cả khi chưa đồng ý cookie
});

// 3. Cấu hình Cookie Authentication
builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme)
    .AddCookie(options =>
    {
        options.LoginPath = "/Account/Login";
        options.LogoutPath = "/Account/Logout";
        options.AccessDeniedPath = "/Account/AccessDenied";
        options.ExpireTimeSpan = TimeSpan.FromDays(7);
        options.SlidingExpiration = true;
        options.Cookie.HttpOnly = true;
        options.Cookie.SameSite = SameSiteMode.Lax;
    });

// 4. Đăng ký Services nghiệp vụ (DI)
builder.Services.AddScoped<IProductService, ProductService>();
builder.Services.AddScoped<IAccountService, AccountService>();
builder.Services.AddScoped<ICartService, CartService>();
builder.Services.AddScoped<IOrderService, OrderService>();
builder.Services.AddScoped<IAdminService, AdminService>();

// 5. Đăng ký Controllers & Razor Views
builder.Services.AddControllersWithViews()
    .AddRazorRuntimeCompilation();

var app = builder.Build();

// 6. Cấu hình HTTP request pipeline
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

// Bắt buộc đặt UseSession sau UseRouting và trước UseAuthentication / UseAuthorization
app.UseSession();

app.UseAuthentication();
app.UseAuthorization();

// Cấu hình Route cho phân hệ Quản trị Areas/Admin
app.MapControllerRoute(
    name: "areas",
    pattern: "{area:exists}/{controller=Dashboard}/{action=Index}/{id?}");

// Cấu hình Route mặc định cho phân hệ Khách hàng
app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
