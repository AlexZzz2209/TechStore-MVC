namespace TechStore.ViewModels;

public class ProductVariantVM
{
    public int VariantId { get; set; }
    public int ProductId { get; set; }
    public string Sku { get; set; } = string.Empty;
    public string? Color { get; set; }
    public string? Configuration { get; set; }
    public decimal Price { get; set; }
    public decimal? OriginalPrice { get; set; }
    public int StockQuantity { get; set; }
    public string? ImageUrl { get; set; }
    public bool IsActive { get; set; }
    public int DiscountPercent { get; set; }

    /// <summary>
    /// Nhãn hiển thị tổng hợp cho biến thể (ví dụ: "Xám Eclipse Gray - 16GB / 512GB")
    /// </summary>
    public string DisplayTitle
    {
        get
        {
            if (!string.IsNullOrWhiteSpace(Color) && !string.IsNullOrWhiteSpace(Configuration))
                return $"{Color} - {Configuration}";
            if (!string.IsNullOrWhiteSpace(Configuration))
                return Configuration;
            if (!string.IsNullOrWhiteSpace(Color))
                return Color;
            return Sku;
        }
    }
}
