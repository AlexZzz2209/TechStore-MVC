using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Http;

namespace TechStore.Areas.Admin.ViewModels;

/// <summary>
/// ViewModel dùng cho trang danh sách Thương hiệu (Index).
/// </summary>
public class BrandAdminListVM
{
    public int BrandId { get; set; }
    public string BrandName { get; set; } = "";
    public string Slug { get; set; } = "";
    public string? LogoUrl { get; set; }
    public string? Description { get; set; }
    public bool IsActive { get; set; }
    public int ProductCount { get; set; }
    public DateTime CreatedAt { get; set; }
}

/// <summary>
/// ViewModel bọc danh sách và từ khóa tìm kiếm cho trang Index Thương hiệu.
/// </summary>
public class BrandAdminIndexVM
{
    public List<BrandAdminListVM> Brands { get; set; } = new();
    public string? SearchKeyword { get; set; }
}

/// <summary>
/// ViewModel dùng cho form Thêm / Sửa thương hiệu.
/// </summary>
public class BrandAdminFormVM
{
    public int BrandId { get; set; }

    [Required(ErrorMessage = "Vui lòng nhập tên thương hiệu")]
    [StringLength(100, ErrorMessage = "Tên thương hiệu tối đa 100 ký tự")]
    public string BrandName { get; set; } = "";

    /// <summary>Slug URL-friendly. Tự động sinh nếu để trống.</summary>
    [StringLength(120, ErrorMessage = "Slug tối đa 120 ký tự")]
    public string? Slug { get; set; }

    [StringLength(500, ErrorMessage = "Mô tả tối đa 500 ký tự")]
    public string? Description { get; set; }

    /// <summary>URL logo nhập tay hoặc đường dẫn file sau khi upload.</summary>
    [StringLength(255)]
    public string? LogoUrl { get; set; }

    /// <summary>File logo upload từ máy tính.</summary>
    public IFormFile? LogoFile { get; set; }

    public bool IsActive { get; set; } = true;
}
