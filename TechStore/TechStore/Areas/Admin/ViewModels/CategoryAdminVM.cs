using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Http;

namespace TechStore.Areas.Admin.ViewModels;

/// <summary>
/// ViewModel dùng cho trang danh sách Danh mục (Index).
/// </summary>
public class CategoryAdminListVM
{
    public int CategoryId { get; set; }
    public string CategoryName { get; set; } = "";
    public string Slug { get; set; } = "";
    public string? Description { get; set; }
    public string? ImageUrl { get; set; }
    public int DisplayOrder { get; set; }
    public bool IsActive { get; set; }
    public int ProductCount { get; set; }
    public DateTime CreatedAt { get; set; }
}

/// <summary>
/// ViewModel bọc danh sách + filter cho trang Index.
/// </summary>
public class CategoryAdminIndexVM
{
    public List<CategoryAdminListVM> Categories { get; set; } = new();
    public string? SearchKeyword { get; set; }
}

/// <summary>
/// ViewModel dùng cho form Thêm / Sửa danh mục.
/// </summary>
public class CategoryAdminFormVM
{
    public int CategoryId { get; set; }

    [Required(ErrorMessage = "Vui lòng nhập tên danh mục")]
    [StringLength(100, ErrorMessage = "Tên danh mục tối đa 100 ký tự")]
    public string CategoryName { get; set; } = "";

    /// <summary>Slug URL-friendly. Tự động sinh nếu để trống.</summary>
    [StringLength(120, ErrorMessage = "Slug tối đa 120 ký tự")]
    public string? Slug { get; set; }

    [StringLength(500, ErrorMessage = "Mô tả tối đa 500 ký tự")]
    public string? Description { get; set; }

    /// <summary>URL ảnh nhập tay hoặc đường dẫn file sau khi upload.</summary>
    [StringLength(255)]
    public string? ImageUrl { get; set; }

    /// <summary>File ảnh upload từ máy tính.</summary>
    public IFormFile? ImageFile { get; set; }

    [Range(0, int.MaxValue, ErrorMessage = "Thứ tự hiển thị không được âm")]
    public int DisplayOrder { get; set; } = 0;
    public bool IsActive { get; set; } = true;
}
