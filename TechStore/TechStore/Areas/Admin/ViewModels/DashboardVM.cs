namespace TechStore.Areas.Admin.ViewModels;

public class DashboardVM
{
    public decimal TotalRevenue { get; set; }
    public int PendingOrders { get; set; }
    public int TotalProducts { get; set; }
    public int TotalCustomers { get; set; }
    public List<LowStockVM> LowStockItems { get; set; } = new();
}

public class LowStockVM
{
    public int VariantId { get; set; }
    public string ProductName { get; set; } = "";
    public string? Color { get; set; }
    public string? Configuration { get; set; }
    public int StockQuantity { get; set; }
    public string Sku { get; set; } = "";
}
