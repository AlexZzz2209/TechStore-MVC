namespace TechStore.ViewModels;

public class UserOrderVM
{
    public int OrderId { get; set; }
    public string OrderCode { get; set; } = string.Empty;
    public DateTime CreatedAt { get; set; }
    public decimal TotalAmount { get; set; }
    public string PaymentMethod { get; set; } = string.Empty;
    public string PaymentStatus { get; set; } = string.Empty;
    public string OrderStatus { get; set; } = string.Empty;
    public string ShippingAddress { get; set; } = string.Empty;
    public List<UserOrderDetailItemVM> Items { get; set; } = new();
}

public class UserOrderDetailItemVM
{
    public string ProductName { get; set; } = string.Empty;
    public string? VariantInfo { get; set; }
    public decimal UnitPrice { get; set; }
    public int Quantity { get; set; }
    public decimal SubTotal => UnitPrice * Quantity;
}
