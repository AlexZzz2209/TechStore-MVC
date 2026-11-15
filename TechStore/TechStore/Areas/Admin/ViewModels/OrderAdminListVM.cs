namespace TechStore.Areas.Admin.ViewModels;

public class OrderAdminListVM
{
    public int OrderId { get; set; }
    public string OrderCode { get; set; } = "";
    public string CustomerName { get; set; } = "";
    public string CustomerPhone { get; set; } = "";
    public decimal TotalAmount { get; set; }
    public string PaymentMethod { get; set; } = "";
    public string OrderStatus { get; set; } = "";
    public DateTime CreatedAt { get; set; }
}

public class OrderAdminIndexVM
{
    public List<OrderAdminListVM> Orders { get; set; } = new();
    public string? FilterStatus { get; set; }
}

public class OrderAdminDetailVM
{
    public int OrderId { get; set; }
    public string OrderCode { get; set; } = "";
    public string CustomerName { get; set; } = "";
    public string CustomerEmail { get; set; } = "";
    public string CustomerPhone { get; set; } = "";
    public string ShippingAddress { get; set; } = "";
    public string? Note { get; set; }
    public decimal TotalAmount { get; set; }
    public string PaymentMethod { get; set; } = "";
    public string PaymentStatus { get; set; } = "";
    public string OrderStatus { get; set; } = "";
    public DateTime CreatedAt { get; set; }
    public List<OrderDetailItemVM> Items { get; set; } = new();
}

public class OrderDetailItemVM
{
    public string ProductName { get; set; } = "";
    public string? VariantInfo { get; set; }
    public decimal UnitPrice { get; set; }
    public int Quantity { get; set; }
    public decimal? SubTotal { get; set; }
}
