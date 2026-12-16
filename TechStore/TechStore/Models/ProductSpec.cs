using System;
using System.Collections.Generic;

namespace TechStore.Models;

public partial class ProductSpec
{
    public int SpecId { get; set; }

    public int ProductId { get; set; }

    public string SpecGroup { get; set; } = null!;

    public string SpecName { get; set; } = null!;

    public string SpecValue { get; set; } = null!;

    public int DisplayOrder { get; set; }

    public virtual Product Product { get; set; } = null!;
}
