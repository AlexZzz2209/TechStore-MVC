using TechStore.Areas.Admin.ViewModels;

namespace TechStore.Services;

public interface IAdminService
{
    Task<DashboardVM> GetDashboardAsync();

    // Products
    Task<ProductAdminIndexVM> GetProductListAsync(string? search, int? categoryId);
    Task<ProductAdminFormVM> GetProductFormAsync(int? productId);
    Task<(bool Success, string Message, int ProductId)> SaveProductAsync(ProductAdminFormVM model, string webRootPath);
    Task<(bool Success, string Message)> DeleteProductAsync(int productId);

    // Categories
    Task<CategoryAdminIndexVM> GetCategoryListAsync(string? search);
    Task<CategoryAdminFormVM?> GetCategoryFormAsync(int categoryId);
    Task<(bool Success, string Message)> SaveCategoryAsync(CategoryAdminFormVM model, string webRootPath);
    Task<(bool Success, string Message)> DeleteCategoryAsync(int categoryId);

    // Brands
    Task<BrandAdminIndexVM> GetBrandListAsync(string? search);
    Task<BrandAdminFormVM?> GetBrandFormAsync(int brandId);
    Task<(bool Success, string Message)> SaveBrandAsync(BrandAdminFormVM model, string webRootPath);
    Task<(bool Success, string Message)> DeleteBrandAsync(int brandId);

    // Orders
    Task<OrderAdminIndexVM> GetOrderListAsync(string? status);
    Task<OrderAdminDetailVM?> GetOrderDetailAsync(int orderId);
    Task<(bool Success, string Message)> UpdateOrderStatusAsync(int orderId, string newStatus);
}
