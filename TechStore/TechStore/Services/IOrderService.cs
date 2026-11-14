using TechStore.Models;
using TechStore.ViewModels;

namespace TechStore.Services;

public interface IOrderService
{
    Task<(bool Success, string? ErrorMessage, Order? Order)> CreateOrderAsync(int? userId, CheckoutVM model, List<CartItemVM> cartItems);
    Task<OrderSuccessVM?> GetOrderSuccessVMAsync(int orderId, int? userId = null);
    Task<List<UserOrderVM>> GetUserOrdersAsync(int userId);
}
