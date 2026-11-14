namespace TechStore.ViewModels;

public class HomeVM
{
    public List<CategoryFilterItemVM> FeaturedCategories { get; set; } = new();
    public List<ProductCardVM> LatestProducts { get; set; } = new();
    public List<ProductCardVM> FeaturedProducts { get; set; } = new();
    public List<BrandFilterItemVM> Brands { get; set; } = new();
}
