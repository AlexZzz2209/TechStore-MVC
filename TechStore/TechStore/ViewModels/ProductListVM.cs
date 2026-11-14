namespace TechStore.ViewModels;

public class ProductListVM
{
    public List<ProductCardVM> Products { get; set; } = new();
    public ProductFilterVM Filter { get; set; } = new();
    public int TotalItems { get; set; }
    public int CurrentPage { get; set; } = 1;
    public int PageSize { get; set; } = 12;
    public int TotalPages => (int)Math.Ceiling((double)TotalItems / (PageSize > 0 ? PageSize : 12));

    public List<CategoryFilterItemVM> Categories { get; set; } = new();
    public List<BrandFilterItemVM> Brands { get; set; } = new();

    public CategoryFilterItemVM? SelectedCategory { get; set; }
    public BrandFilterItemVM? SelectedBrand { get; set; }
}
