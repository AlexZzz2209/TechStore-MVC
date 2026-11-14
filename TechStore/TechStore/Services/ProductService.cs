using Microsoft.EntityFrameworkCore;
using TechStore.Data;
using TechStore.Models;
using TechStore.ViewModels;

namespace TechStore.Services;

public class ProductService : IProductService
{
    private readonly TechStoreDbContext _context;

    public ProductService(TechStoreDbContext context)
    {
        _context = context;
    }

    public async Task<HomeVM> GetHomeDataAsync()
    {
        // 1. Danh mục nổi bật kèm số lượng sản phẩm
        var categories = await _context.Categories
            .AsNoTracking()
            .Where(c => c.IsActive)
            .OrderBy(c => c.DisplayOrder)
            .Take(8)
            .Select(c => new CategoryFilterItemVM
            {
                CategoryId = c.CategoryId,
                CategoryName = c.CategoryName,
                Slug = c.Slug,
                Description = c.Description,
                ImageUrl = c.ImageUrl,
                ProductCount = c.Products.Count(p => p.IsActive)
            })
            .ToListAsync();

        // 2. Sản phẩm mới nhất (kèm thông tin biến thể để lấy giá thấp nhất)
        var latestProducts = await _context.Products
            .AsNoTracking()
            .Where(p => p.IsActive)
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants.Where(v => v.IsActive))
            .OrderByDescending(p => p.CreatedAt)
            .Take(8)
            .ToListAsync();

        // 3. Sản phẩm nổi bật (IsFeatured = true)
        var featuredProducts = await _context.Products
            .AsNoTracking()
            .Where(p => p.IsActive && p.IsFeatured)
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants.Where(v => v.IsActive))
            .Take(8)
            .ToListAsync();

        // 4. Danh sách thương hiệu
        var brands = await _context.Brands
            .AsNoTracking()
            .Where(b => b.IsActive)
            .OrderBy(b => b.BrandName)
            .Select(b => new BrandFilterItemVM
            {
                BrandId = b.BrandId,
                BrandName = b.BrandName,
                Slug = b.Slug,
                LogoUrl = b.LogoUrl,
                ProductCount = b.Products.Count(p => p.IsActive)
            })
            .ToListAsync();

        return new HomeVM
        {
            FeaturedCategories = categories,
            LatestProducts = latestProducts.Select(MapToProductCardVM).ToList(),
            FeaturedProducts = featuredProducts.Select(MapToProductCardVM).ToList(),
            Brands = brands
        };
    }

    public async Task<ProductListVM> GetProductListAsync(ProductFilterVM filter)
    {
        var query = _context.Products
            .AsNoTracking()
            .Where(p => p.IsActive);

        // Lọc theo Danh mục
        if (!string.IsNullOrWhiteSpace(filter.CategorySlug))
        {
            query = query.Where(p => p.Category.Slug == filter.CategorySlug);
        }

        // Lọc theo Thương hiệu
        if (!string.IsNullOrWhiteSpace(filter.BrandSlug))
        {
            query = query.Where(p => p.Brand.Slug == filter.BrandSlug);
        }

        // Lọc theo Từ khóa tìm kiếm
        if (!string.IsNullOrWhiteSpace(filter.Search))
        {
            var search = filter.Search.Trim();
            query = query.Where(p =>
                p.ProductName.Contains(search) ||
                (p.ShortDescription != null && p.ShortDescription.Contains(search)) ||
                p.Brand.BrandName.Contains(search) ||
                p.Category.CategoryName.Contains(search));
        }

        // Lọc theo Khoảng giá (dựa vào biến thể thấp nhất có giá nằm trong khoảng)
        if (!string.IsNullOrWhiteSpace(filter.PriceRange) && filter.PriceRange != "all")
        {
            query = filter.PriceRange switch
            {
                "under-5m" => query.Where(p => p.ProductVariants.Any(v => v.IsActive && v.Price < 5000000)),
                "5m-15m" => query.Where(p => p.ProductVariants.Any(v => v.IsActive && v.Price >= 5000000 && v.Price <= 15000000)),
                "15m-30m" => query.Where(p => p.ProductVariants.Any(v => v.IsActive && v.Price >= 15000000 && v.Price <= 30000000)),
                "above-30m" => query.Where(p => p.ProductVariants.Any(v => v.IsActive && v.Price > 30000000)),
                _ => query
            };
        }

        // Sắp xếp
        query = filter.SortBy switch
        {
            "price-asc" => query.OrderBy(p => p.ProductVariants.Where(v => v.IsActive).Min(v => (decimal?)v.Price) ?? decimal.MaxValue),
            "price-desc" => query.OrderByDescending(p => p.ProductVariants.Where(v => v.IsActive).Min(v => (decimal?)v.Price) ?? 0),
            "name-asc" => query.OrderBy(p => p.ProductName),
            "name-desc" => query.OrderByDescending(p => p.ProductName),
            _ => query.OrderByDescending(p => p.CreatedAt) // "newest" mặc định
        };

        // Đếm tổng số lượng thỏa mãn bộ lọc
        var totalItems = await query.CountAsync();

        // Phân trang
        var currentPage = filter.Page < 1 ? 1 : filter.Page;
        var pageSize = filter.PageSize <= 0 ? 12 : filter.PageSize;

        var products = await query
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants.Where(v => v.IsActive))
            .Skip((currentPage - 1) * pageSize)
            .Take(pageSize)
            .ToListAsync();

        // Lấy danh mục phục vụ Sidebar Filter
        var categories = await _context.Categories
            .AsNoTracking()
            .Where(c => c.IsActive)
            .OrderBy(c => c.DisplayOrder)
            .Select(c => new CategoryFilterItemVM
            {
                CategoryId = c.CategoryId,
                CategoryName = c.CategoryName,
                Slug = c.Slug,
                Description = c.Description,
                ImageUrl = c.ImageUrl,
                ProductCount = c.Products.Count(p => p.IsActive)
            })
            .ToListAsync();

        foreach (var cat in categories)
        {
            cat.IsSelected = string.Equals(cat.Slug, filter.CategorySlug, StringComparison.OrdinalIgnoreCase);
        }

        // Lấy thương hiệu phục vụ Sidebar Filter
        var brands = await _context.Brands
            .AsNoTracking()
            .Where(b => b.IsActive)
            .OrderBy(b => b.BrandName)
            .Select(b => new BrandFilterItemVM
            {
                BrandId = b.BrandId,
                BrandName = b.BrandName,
                Slug = b.Slug,
                LogoUrl = b.LogoUrl,
                ProductCount = b.Products.Count(p => p.IsActive)
            })
            .ToListAsync();

        foreach (var br in brands)
        {
            br.IsSelected = string.Equals(br.Slug, filter.BrandSlug, StringComparison.OrdinalIgnoreCase);
        }

        return new ProductListVM
        {
            Products = products.Select(MapToProductCardVM).ToList(),
            Filter = filter,
            TotalItems = totalItems,
            CurrentPage = currentPage,
            PageSize = pageSize,
            Categories = categories,
            Brands = brands,
            SelectedCategory = categories.FirstOrDefault(c => c.IsSelected),
            SelectedBrand = brands.FirstOrDefault(b => b.IsSelected)
        };
    }

    public async Task<ProductDetailVM?> GetProductDetailBySlugAsync(string slug)
    {
        if (string.IsNullOrWhiteSpace(slug))
            return null;

        var product = await _context.Products
            .AsNoTracking()
            .Where(p => p.IsActive && p.Slug == slug)
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants.Where(v => v.IsActive))
            .Include(p => p.ProductSpecs.OrderBy(s => s.DisplayOrder))
            .FirstOrDefaultAsync();

        if (product == null)
            return null;

        var variants = product.ProductVariants
            .Where(v => v.IsActive)
            .OrderBy(v => v.Price)
            .Select(v =>
            {
                int discountPercent = 0;
                if (v.OriginalPrice.HasValue && v.OriginalPrice.Value > v.Price && v.OriginalPrice.Value > 0)
                {
                    discountPercent = (int)Math.Round((v.OriginalPrice.Value - v.Price) / v.OriginalPrice.Value * 100);
                }

                return new ProductVariantVM
                {
                    VariantId = v.VariantId,
                    ProductId = v.ProductId,
                    Sku = v.Sku,
                    Color = v.Color,
                    Configuration = v.Configuration,
                    Price = v.Price,
                    OriginalPrice = v.OriginalPrice,
                    StockQuantity = v.StockQuantity,
                    ImageUrl = v.ImageUrl,
                    IsActive = v.IsActive,
                    DiscountPercent = discountPercent
                };
            })
            .ToList();

        // Biến thể mặc định: Ưu tiên biến thể còn hàng có giá thấp nhất, nếu không còn thì lấy biến thể đầu tiên
        var defaultVariant = variants.FirstOrDefault(v => v.StockQuantity > 0) ?? variants.FirstOrDefault();

        // Nhóm các thông số kỹ thuật theo SpecGroup
        var specGroups = product.ProductSpecs
            .GroupBy(s => s.SpecGroup)
            .Select(g => new ProductSpecGroupVM
            {
                GroupName = g.Key,
                Specs = g.OrderBy(s => s.DisplayOrder).Select(s => new ProductSpecVM
                {
                    SpecId = s.SpecId,
                    SpecGroup = s.SpecGroup,
                    SpecName = s.SpecName,
                    SpecValue = s.SpecValue,
                    DisplayOrder = s.DisplayOrder
                }).ToList()
            })
            .ToList();

        // Lấy 4 sản phẩm liên quan cùng danh mục
        var relatedProducts = await _context.Products
            .AsNoTracking()
            .Where(p => p.IsActive && p.CategoryId == product.CategoryId && p.ProductId != product.ProductId)
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants.Where(v => v.IsActive))
            .Take(4)
            .ToListAsync();

        return new ProductDetailVM
        {
            ProductId = product.ProductId,
            ProductName = product.ProductName,
            Slug = product.Slug,
            CategoryId = product.CategoryId,
            CategoryName = product.Category?.CategoryName ?? string.Empty,
            CategorySlug = product.Category?.Slug ?? string.Empty,
            BrandId = product.BrandId,
            BrandName = product.Brand?.BrandName ?? string.Empty,
            BrandSlug = product.Brand?.Slug ?? string.Empty,
            BrandLogoUrl = product.Brand?.LogoUrl,
            ShortDescription = product.ShortDescription,
            FullDescription = product.FullDescription,
            MainImageUrl = !string.IsNullOrWhiteSpace(product.MainImageUrl) ? product.MainImageUrl : defaultVariant?.ImageUrl,
            IsFeatured = product.IsFeatured,
            CreatedAt = product.CreatedAt,
            Variants = variants,
            DefaultVariant = defaultVariant,
            SpecGroups = specGroups,
            RelatedProducts = relatedProducts.Select(MapToProductCardVM).ToList()
        };
    }

    private static ProductCardVM MapToProductCardVM(Product p)
    {
        var activeVariants = p.ProductVariants.Where(v => v.IsActive).ToList();
        var minVariant = activeVariants.OrderBy(v => v.Price).FirstOrDefault();
        
        decimal minPrice = minVariant?.Price ?? 0;
        decimal? originalPrice = minVariant?.OriginalPrice;
        
        int discountPercent = 0;
        if (originalPrice.HasValue && originalPrice.Value > minPrice && originalPrice.Value > 0)
        {
            discountPercent = (int)Math.Round((originalPrice.Value - minPrice) / originalPrice.Value * 100);
        }

        return new ProductCardVM
        {
            ProductId = p.ProductId,
            ProductName = p.ProductName,
            Slug = p.Slug,
            CategoryName = p.Category?.CategoryName ?? string.Empty,
            CategorySlug = p.Category?.Slug ?? string.Empty,
            BrandName = p.Brand?.BrandName ?? string.Empty,
            BrandSlug = p.Brand?.Slug ?? string.Empty,
            MainImageUrl = !string.IsNullOrWhiteSpace(p.MainImageUrl) ? p.MainImageUrl : minVariant?.ImageUrl,
            ShortDescription = p.ShortDescription,
            MinPrice = minPrice,
            OriginalPrice = originalPrice,
            DiscountPercent = discountPercent,
            TotalStock = activeVariants.Sum(v => v.StockQuantity),
            VariantCount = activeVariants.Count,
            IsFeatured = p.IsFeatured,
            CreatedAt = p.CreatedAt
        };
    }
}
