namespace TechStore.ViewModels;

public class ProductSpecVM
{
    public int SpecId { get; set; }
    public string SpecGroup { get; set; } = string.Empty;
    public string SpecName { get; set; } = string.Empty;
    public string SpecValue { get; set; } = string.Empty;
    public int DisplayOrder { get; set; }
}

public class ProductSpecGroupVM
{
    public string GroupName { get; set; } = string.Empty;
    public List<ProductSpecVM> Specs { get; set; } = new();
}
