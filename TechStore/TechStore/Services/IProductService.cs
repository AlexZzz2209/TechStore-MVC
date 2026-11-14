namespace TechStore.Services;

using TechStore.ViewModels;

public interface IProductService
{
    Task<HomeVM> GetHomeDataAsync();
    Task<ProductListVM> GetProductListAsync(ProductFilterVM filter);
    Task<ProductDetailVM?> GetProductDetailBySlugAsync(string slug);
}
