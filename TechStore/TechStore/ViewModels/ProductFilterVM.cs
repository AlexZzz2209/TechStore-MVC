namespace TechStore.ViewModels;

public class ProductFilterVM
{
    public string? Search { get; set; }
    public string? CategorySlug { get; set; }
    public string? BrandSlug { get; set; }
    public string? PriceRange { get; set; } = "all";
    public string? SortBy { get; set; } = "newest";
    public int Page { get; set; } = 1;
    public int PageSize { get; set; } = 12;
}
