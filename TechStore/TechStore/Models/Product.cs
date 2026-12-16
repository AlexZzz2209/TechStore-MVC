using System;
using System.Collections.Generic;

namespace TechStore.Models;

public partial class Product
{
    public int ProductId { get; set; }

    public string ProductName { get; set; } = null!;

    public string Slug { get; set; } = null!;

    public int CategoryId { get; set; }

    public int BrandId { get; set; }

    public string? ShortDescription { get; set; }

    public string? FullDescription { get; set; }

    public string? MainImageUrl { get; set; }

    public bool IsFeatured { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedAt { get; set; }

    public DateTime? UpdatedAt { get; set; }

    public virtual Brand Brand { get; set; } = null!;

    public virtual Category Category { get; set; } = null!;

    public virtual ICollection<ProductSpec> ProductSpecs { get; set; } = new List<ProductSpec>();

    public virtual ICollection<ProductVariant> ProductVariants { get; set; } = new List<ProductVariant>();
}
