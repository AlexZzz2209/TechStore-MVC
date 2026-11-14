namespace TechStore.ViewModels;

public class ProductDetailVM
{
    public int ProductId { get; set; }
    public string ProductName { get; set; } = string.Empty;
    public string Slug { get; set; } = string.Empty;
    public int CategoryId { get; set; }
    public string CategoryName { get; set; } = string.Empty;
    public string CategorySlug { get; set; } = string.Empty;
    public int BrandId { get; set; }
    public string BrandName { get; set; } = string.Empty;
    public string BrandSlug { get; set; } = string.Empty;
    public string? BrandLogoUrl { get; set; }
    public string? ShortDescription { get; set; }
    public string? FullDescription { get; set; }
    public string? MainImageUrl { get; set; }
    public bool IsFeatured { get; set; }
    public DateTime CreatedAt { get; set; }

    // Danh sách biến thể & biến thể mặc định
    public List<ProductVariantVM> Variants { get; set; } = new();
    public ProductVariantVM? DefaultVariant { get; set; }

    // Danh sách các thông số kỹ thuật gom theo nhóm
    public List<ProductSpecGroupVM> SpecGroups { get; set; } = new();

    // Sản phẩm liên quan cùng danh mục
    public List<ProductCardVM> RelatedProducts { get; set; } = new();

    // Danh sách các màu duy nhất và cấu hình duy nhất phục vụ bộ lọc giao diện nếu cần
    public List<string> AvailableColors => Variants
        .Where(v => !string.IsNullOrWhiteSpace(v.Color))
        .Select(v => v.Color!)
        .Distinct(StringComparer.OrdinalIgnoreCase)
        .ToList();

    public List<string> AvailableConfigurations => Variants
        .Where(v => !string.IsNullOrWhiteSpace(v.Configuration))
        .Select(v => v.Configuration!)
        .Distinct(StringComparer.OrdinalIgnoreCase)
        .ToList();
}
