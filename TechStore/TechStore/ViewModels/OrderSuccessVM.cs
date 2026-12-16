namespace TechStore.ViewModels;

public class OrderSuccessVM
{
    public int OrderId { get; set; }
    public string OrderCode { get; set; } = string.Empty;
    public string CustomerName { get; set; } = string.Empty;
    public string CustomerEmail { get; set; } = string.Empty;
    public string CustomerPhone { get; set; } = string.Empty;
    public string ShippingAddress { get; set; } = string.Empty;
    public string? Note { get; set; }
    public decimal TotalAmount { get; set; }
    public string PaymentMethod { get; set; } = string.Empty;
    public string PaymentStatus { get; set; } = string.Empty;
    public string OrderStatus { get; set; } = string.Empty;
    public DateTime CreatedAt { get; set; }

    // Hỗ trợ VietQR
    public string VietQrUrl { get; set; } = string.Empty;
    public string BankName { get; set; } = "MB Bank (Ngân hàng Quân Đội)";
    public string BankAccount { get; set; } = "7922092007";
    public string AccountHolder { get; set; } = "NGUYEN TRONG TOAN";

    public List<UserOrderDetailItemVM> Items { get; set; } = new();
}
