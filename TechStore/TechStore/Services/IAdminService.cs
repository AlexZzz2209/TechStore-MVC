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

    // Orders
    Task<OrderAdminIndexVM> GetOrderListAsync(string? status);
    Task<OrderAdminDetailVM?> GetOrderDetailAsync(int orderId);
    Task<(bool Success, string Message)> UpdateOrderStatusAsync(int orderId, string newStatus);
}
