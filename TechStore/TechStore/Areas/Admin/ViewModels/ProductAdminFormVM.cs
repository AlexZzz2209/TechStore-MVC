using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Http;

namespace TechStore.Areas.Admin.ViewModels;

public class ProductAdminFormVM
{
    public int ProductId { get; set; }

    [Required(ErrorMessage = "Vui lòng nhập tên sản phẩm")]
    public string ProductName { get; set; } = "";

    [Required(ErrorMessage = "Vui lòng chọn danh mục")]
    public int CategoryId { get; set; }

    [Required(ErrorMessage = "Vui lòng chọn thương hiệu")]
    public int BrandId { get; set; }

    public string? ShortDescription { get; set; }
    public string? FullDescription { get; set; }
    public string? MainImageUrl { get; set; }
    public IFormFile? MainImageFile { get; set; }
    public bool IsActive { get; set; } = true;
    public bool IsFeatured { get; set; }

    public List<VariantFormVM> Variants { get; set; } = new();
    public List<SpecFormVM> Specs { get; set; } = new();

    // For dropdowns
    public List<TechStore.Models.Category> Categories { get; set; } = new();
    public List<TechStore.Models.Brand> Brands { get; set; } = new();
}

public class VariantFormVM
{
    public int VariantId { get; set; }
    public string Sku { get; set; } = "";
    public string? Color { get; set; }
    public string? Configuration { get; set; }
    public decimal Price { get; set; }
    public decimal? OriginalPrice { get; set; }
    public int StockQuantity { get; set; }
    public string? ImageUrl { get; set; }
    public bool IsActive { get; set; } = true;
    public bool IsDeleted { get; set; }
}

public class SpecFormVM
{
    public int SpecId { get; set; }
    public string SpecGroup { get; set; } = "";
    public string SpecName { get; set; } = "";
    public string SpecValue { get; set; } = "";
    public int DisplayOrder { get; set; }
    public bool IsDeleted { get; set; }
}
