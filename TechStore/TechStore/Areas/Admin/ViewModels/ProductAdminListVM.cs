namespace TechStore.Areas.Admin.ViewModels;

public class ProductAdminListVM
{
    public int ProductId { get; set; }
    public string ProductName { get; set; } = "";
    public string CategoryName { get; set; } = "";
    public string BrandName { get; set; } = "";
    public string? MainImageUrl { get; set; }
    public bool IsActive { get; set; }
    public int VariantCount { get; set; }
    public DateTime CreatedAt { get; set; }
}

public class ProductAdminIndexVM
{
    public List<ProductAdminListVM> Products { get; set; } = new();
    public string? SearchKeyword { get; set; }
    public int? FilterCategoryId { get; set; }
    public List<TechStore.Models.Category> Categories { get; set; } = new();
}
