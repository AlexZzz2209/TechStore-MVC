namespace TechStore.ViewModels;

public class BrandFilterItemVM
{
    public int BrandId { get; set; }
    public string BrandName { get; set; } = string.Empty;
    public string Slug { get; set; } = string.Empty;
    public string? LogoUrl { get; set; }
    public int ProductCount { get; set; }
    public bool IsSelected { get; set; }
}
