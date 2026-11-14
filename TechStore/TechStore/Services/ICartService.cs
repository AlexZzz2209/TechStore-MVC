using TechStore.ViewModels;

namespace TechStore.Services;

public interface ICartService
{
    List<CartItemVM> GetCart();
    Task<(bool Success, string Message, int TotalCount)> AddToCartAsync(int variantId, int quantity = 1);
    Task<(bool Success, string Message, int NewQuantity, decimal ItemSubTotal, decimal CartTotal, int CartCount)> UpdateQuantityAsync(int variantId, int quantity);
    (bool Success, string Message, decimal CartTotal, int CartCount) RemoveItem(int variantId);
    void ClearCart();
    int GetCartCount();
    decimal GetCartTotal();
}
