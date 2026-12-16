using Microsoft.EntityFrameworkCore;
using TechStore.Areas.Admin.ViewModels;
using TechStore.Data;
using TechStore.Models;
using System.Text;
using System.Text.RegularExpressions;

namespace TechStore.Services;

public class AdminService : IAdminService
{
    private readonly TechStoreDbContext _context;

    public AdminService(TechStoreDbContext context)
    {
        _context = context;
    }

    // ─────────────────────────── DASHBOARD ───────────────────────────

    public async Task<DashboardVM> GetDashboardAsync()
    {
        var totalRevenue = await _context.Orders
            .Where(o => o.OrderStatus == "Completed")
            .SumAsync(o => (decimal?)o.TotalAmount) ?? 0;

        var pendingOrders = await _context.Orders
            .CountAsync(o => o.OrderStatus == "Pending");

        var totalProducts = await _context.Products
            .CountAsync(p => p.IsActive);

        var totalCustomers = await _context.Users
            .CountAsync(u => u.Role == "Customer");

        var lowStockItems = await _context.ProductVariants
            .AsNoTracking()
            .Include(v => v.Product)
            .Where(v => v.StockQuantity < 5)
            .Select(v => new LowStockVM
            {
                VariantId = v.VariantId,
                ProductName = v.Product.ProductName,
                Color = v.Color,
                Configuration = v.Configuration,
                StockQuantity = v.StockQuantity,
                Sku = v.Sku
            })
            .ToListAsync();

        return new DashboardVM
        {
            TotalRevenue = totalRevenue,
            PendingOrders = pendingOrders,
            TotalProducts = totalProducts,
            TotalCustomers = totalCustomers,
            LowStockItems = lowStockItems
        };
    }

    // ─────────────────────────── PRODUCTS ───────────────────────────

    public async Task<ProductAdminIndexVM> GetProductListAsync(string? search, int? categoryId)
    {
        var query = _context.Products
            .AsNoTracking()
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .Include(p => p.ProductVariants)
            .AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            query = query.Where(p => p.ProductName.Contains(search));

        if (categoryId.HasValue)
            query = query.Where(p => p.CategoryId == categoryId.Value);

        var products = await query
            .OrderByDescending(p => p.CreatedAt)
            .ToListAsync();

        var categories = await _context.Categories.AsNoTracking().OrderBy(c => c.CategoryName).ToListAsync();

        return new ProductAdminIndexVM
        {
            Products = products.Select(p => new ProductAdminListVM
            {
                ProductId = p.ProductId,
                ProductName = p.ProductName,
                CategoryName = p.Category.CategoryName,
                BrandName = p.Brand.BrandName,
                MainImageUrl = p.MainImageUrl,
                IsActive = p.IsActive,
                VariantCount = p.ProductVariants.Count,
                CreatedAt = p.CreatedAt
            }).ToList(),
            SearchKeyword = search,
            FilterCategoryId = categoryId,
            Categories = categories
        };
    }

    public async Task<ProductAdminFormVM> GetProductFormAsync(int? productId)
    {
        var categories = await _context.Categories.AsNoTracking().OrderBy(c => c.CategoryName).ToListAsync();
        var brands = await _context.Brands.AsNoTracking().OrderBy(b => b.BrandName).ToListAsync();

        if (productId == null)
        {
            return new ProductAdminFormVM
            {
                Categories = categories,
                Brands = brands
            };
        }

        var product = await _context.Products
            .Include(p => p.ProductVariants)
            .Include(p => p.ProductSpecs)
            .Include(p => p.Category)
            .Include(p => p.Brand)
            .FirstOrDefaultAsync(p => p.ProductId == productId);

        if (product == null)
        {
            return new ProductAdminFormVM
            {
                Categories = categories,
                Brands = brands
            };
        }

        return new ProductAdminFormVM
        {
            ProductId = product.ProductId,
            ProductName = product.ProductName,
            CategoryId = product.CategoryId,
            BrandId = product.BrandId,
            ShortDescription = product.ShortDescription,
            FullDescription = product.FullDescription,
            MainImageUrl = product.MainImageUrl,
            IsActive = product.IsActive,
            IsFeatured = product.IsFeatured,
            Categories = categories,
            Brands = brands,
            Variants = product.ProductVariants.Select(v => new VariantFormVM
            {
                VariantId = v.VariantId,
                Sku = v.Sku,
                Color = v.Color,
                Configuration = v.Configuration,
                Price = v.Price,
                OriginalPrice = v.OriginalPrice,
                StockQuantity = v.StockQuantity,
                ImageUrl = v.ImageUrl,
                IsActive = v.IsActive
            }).ToList(),
            Specs = product.ProductSpecs
                .OrderBy(s => s.DisplayOrder)
                .Select(s => new SpecFormVM
                {
                    SpecId = s.SpecId,
                    SpecGroup = s.SpecGroup,
                    SpecName = s.SpecName,
                    SpecValue = s.SpecValue,
                    DisplayOrder = s.DisplayOrder
                }).ToList()
        };
    }

    public async Task<(bool Success, string Message, int ProductId)> SaveProductAsync(ProductAdminFormVM model, string webRootPath)
    {
        await using var transaction = await _context.Database.BeginTransactionAsync();
        try
        {
            // Handle image upload
            string? imageUrl = model.MainImageUrl;
            if (model.MainImageFile != null && model.MainImageFile.Length > 0)
            {
                var imagesFolder = Path.Combine(webRootPath, "images", "products");
                if (!Directory.Exists(imagesFolder))
                    Directory.CreateDirectory(imagesFolder);

                var ext = Path.GetExtension(model.MainImageFile.FileName);
                var fileName = $"{Guid.NewGuid()}{ext}";
                var filePath = Path.Combine(imagesFolder, fileName);
                await using var stream = new FileStream(filePath, FileMode.Create);
                await model.MainImageFile.CopyToAsync(stream);
                imageUrl = $"/images/products/{fileName}";
            }

            var slug = GenerateSlug(model.ProductName);

            if (model.ProductId == 0)
            {
                // Insert new product
                var product = new Product
                {
                    ProductName = model.ProductName,
                    Slug = slug,
                    CategoryId = model.CategoryId,
                    BrandId = model.BrandId,
                    ShortDescription = model.ShortDescription,
                    FullDescription = model.FullDescription,
                    MainImageUrl = imageUrl,
                    IsActive = model.IsActive,
                    IsFeatured = model.IsFeatured,
                    CreatedAt = DateTime.Now
                };
                _context.Products.Add(product);
                await _context.SaveChangesAsync();

                // Add variants
                foreach (var v in model.Variants.Where(v => !v.IsDeleted))
                {
                    _context.ProductVariants.Add(new ProductVariant
                    {
                        ProductId = product.ProductId,
                        Sku = v.Sku,
                        Color = v.Color,
                        Configuration = v.Configuration,
                        Price = v.Price,
                        OriginalPrice = v.OriginalPrice,
                        StockQuantity = v.StockQuantity,
                        ImageUrl = v.ImageUrl,
                        IsActive = v.IsActive,
                        CreatedAt = DateTime.Now
                    });
                }

                // Add specs
                foreach (var s in model.Specs.Where(s => !s.IsDeleted))
                {
                    _context.ProductSpecs.Add(new ProductSpec
                    {
                        ProductId = product.ProductId,
                        SpecGroup = s.SpecGroup,
                        SpecName = s.SpecName,
                        SpecValue = s.SpecValue,
                        DisplayOrder = s.DisplayOrder
                    });
                }

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();
                return (true, "Thêm sản phẩm thành công!", product.ProductId);
            }
            else
            {
                // Update existing product
                var product = await _context.Products
                    .Include(p => p.ProductVariants)
                    .Include(p => p.ProductSpecs)
                    .FirstOrDefaultAsync(p => p.ProductId == model.ProductId);

                if (product == null)
                {
                    await transaction.RollbackAsync();
                    return (false, "Không tìm thấy sản phẩm.", 0);
                }

                product.ProductName = model.ProductName;
                product.Slug = slug;
                product.CategoryId = model.CategoryId;
                product.BrandId = model.BrandId;
                product.ShortDescription = model.ShortDescription;
                product.FullDescription = model.FullDescription;
                if (imageUrl != null)
                    product.MainImageUrl = imageUrl;
                product.IsActive = model.IsActive;
                product.IsFeatured = model.IsFeatured;
                product.UpdatedAt = DateTime.Now;

                // Handle variants
                foreach (var v in model.Variants)
                {
                    if (v.VariantId == 0)
                    {
                        // New variant
                        _context.ProductVariants.Add(new ProductVariant
                        {
                            ProductId = product.ProductId,
                            Sku = v.Sku,
                            Color = v.Color,
                            Configuration = v.Configuration,
                            Price = v.Price,
                            OriginalPrice = v.OriginalPrice,
                            StockQuantity = v.StockQuantity,
                            ImageUrl = v.ImageUrl,
                            IsActive = v.IsActive,
                            CreatedAt = DateTime.Now
                        });
                    }
                    else if (v.IsDeleted)
                    {
                        var existing = product.ProductVariants.FirstOrDefault(x => x.VariantId == v.VariantId);
                        if (existing != null)
                            _context.ProductVariants.Remove(existing);
                    }
                    else
                    {
                        var existing = product.ProductVariants.FirstOrDefault(x => x.VariantId == v.VariantId);
                        if (existing != null)
                        {
                            existing.Sku = v.Sku;
                            existing.Color = v.Color;
                            existing.Configuration = v.Configuration;
                            existing.Price = v.Price;
                            existing.OriginalPrice = v.OriginalPrice;
                            existing.StockQuantity = v.StockQuantity;
                            existing.ImageUrl = v.ImageUrl;
                            existing.IsActive = v.IsActive;
                        }
                    }
                }

                // Handle specs
                foreach (var s in model.Specs)
                {
                    if (s.SpecId == 0)
                    {
                        _context.ProductSpecs.Add(new ProductSpec
                        {
                            ProductId = product.ProductId,
                            SpecGroup = s.SpecGroup,
                            SpecName = s.SpecName,
                            SpecValue = s.SpecValue,
                            DisplayOrder = s.DisplayOrder
                        });
                    }
                    else if (s.IsDeleted)
                    {
                        var existing = product.ProductSpecs.FirstOrDefault(x => x.SpecId == s.SpecId);
                        if (existing != null)
                            _context.ProductSpecs.Remove(existing);
                    }
                    else
                    {
                        var existing = product.ProductSpecs.FirstOrDefault(x => x.SpecId == s.SpecId);
                        if (existing != null)
                        {
                            existing.SpecGroup = s.SpecGroup;
                            existing.SpecName = s.SpecName;
                            existing.SpecValue = s.SpecValue;
                            existing.DisplayOrder = s.DisplayOrder;
                        }
                    }
                }

                await _context.SaveChangesAsync();
                await transaction.CommitAsync();
                return (true, "Cập nhật sản phẩm thành công!", product.ProductId);
            }
        }
        catch (Exception ex)
        {
            await transaction.RollbackAsync();
            return (false, $"Lỗi: {ex.Message}", 0);
        }
    }

    public async Task<(bool Success, string Message)> DeleteProductAsync(int productId)
    {
        try
        {
            // Check if product has order details via variants
            var variantIds = await _context.ProductVariants
                .Where(v => v.ProductId == productId)
                .Select(v => v.VariantId)
                .ToListAsync();

            var hasOrders = await _context.OrderDetails
                .AnyAsync(od => od.VariantId.HasValue && variantIds.Contains(od.VariantId.Value));

            if (hasOrders)
                return (false, "Không thể xóa, sản phẩm có trong đơn hàng.");

            var product = await _context.Products
                .Include(p => p.ProductSpecs)
                .Include(p => p.ProductVariants)
                .FirstOrDefaultAsync(p => p.ProductId == productId);

            if (product == null)
                return (false, "Không tìm thấy sản phẩm.");

            _context.ProductSpecs.RemoveRange(product.ProductSpecs);
            _context.ProductVariants.RemoveRange(product.ProductVariants);
            _context.Products.Remove(product);
            await _context.SaveChangesAsync();

            return (true, "Đã xóa sản phẩm thành công.");
        }
        catch (Exception ex)
        {
            return (false, $"Lỗi khi xóa: {ex.Message}");
        }
    }

    // ─────────────────────────── CATEGORIES ───────────────────────────

    public async Task<CategoryAdminIndexVM> GetCategoryListAsync(string? search)
    {
        var query = _context.Categories
            .AsNoTracking()
            .Include(c => c.Products)
            .AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            query = query.Where(c => c.CategoryName.Contains(search) || c.Slug.Contains(search));

        var categories = await query
            .OrderBy(c => c.DisplayOrder)
            .ThenBy(c => c.CategoryName)
            .Select(c => new CategoryAdminListVM
            {
                CategoryId = c.CategoryId,
                CategoryName = c.CategoryName,
                Slug = c.Slug,
                Description = c.Description,
                ImageUrl = c.ImageUrl,
                DisplayOrder = c.DisplayOrder,
                IsActive = c.IsActive,
                ProductCount = c.Products.Count,
                CreatedAt = c.CreatedAt
            })
            .ToListAsync();

        return new CategoryAdminIndexVM
        {
            Categories = categories,
            SearchKeyword = search
        };
    }

    public async Task<CategoryAdminFormVM?> GetCategoryFormAsync(int categoryId)
    {
        var category = await _context.Categories
            .AsNoTracking()
            .FirstOrDefaultAsync(c => c.CategoryId == categoryId);

        if (category == null) return null;

        return new CategoryAdminFormVM
        {
            CategoryId = category.CategoryId,
            CategoryName = category.CategoryName,
            Slug = category.Slug,
            Description = category.Description,
            ImageUrl = category.ImageUrl,
            DisplayOrder = category.DisplayOrder,
            IsActive = category.IsActive
        };
    }

    public async Task<(bool Success, string Message)> SaveCategoryAsync(CategoryAdminFormVM model, string webRootPath)
    {
        try
        {
            string? imageUrl = string.IsNullOrWhiteSpace(model.ImageUrl) ? null : model.ImageUrl.Trim();
            if (model.ImageFile != null && model.ImageFile.Length > 0)
            {
                var imagesFolder = Path.Combine(webRootPath, "images", "categories");
                if (!Directory.Exists(imagesFolder))
                    Directory.CreateDirectory(imagesFolder);

                var ext = Path.GetExtension(model.ImageFile.FileName);
                var fileName = $"{Guid.NewGuid()}{ext}";
                var filePath = Path.Combine(imagesFolder, fileName);
                await using var stream = new FileStream(filePath, FileMode.Create);
                await model.ImageFile.CopyToAsync(stream);
                imageUrl = $"/images/categories/{fileName}";
            }

            var slug = string.IsNullOrWhiteSpace(model.Slug)
                ? GenerateSlug(model.CategoryName)
                : GenerateSlug(model.Slug);

            var slugExists = await _context.Categories
                .AnyAsync(c => c.Slug == slug && c.CategoryId != model.CategoryId);

            if (slugExists)
                return (false, $"Slug \"{slug}\" đã tồn tại. Vui lòng chọn tên hoặc slug khác.");

            if (model.CategoryId == 0)
            {
                var category = new Category
                {
                    CategoryName = model.CategoryName.Trim(),
                    Slug = slug,
                    Description = string.IsNullOrWhiteSpace(model.Description) ? null : model.Description.Trim(),
                    ImageUrl = imageUrl,
                    DisplayOrder = model.DisplayOrder,
                    IsActive = model.IsActive,
                    CreatedAt = DateTime.Now
                };
                _context.Categories.Add(category);
                await _context.SaveChangesAsync();
                return (true, "Thêm danh mục thành công!");
            }
            else
            {
                var category = await _context.Categories
                    .FirstOrDefaultAsync(c => c.CategoryId == model.CategoryId);

                if (category == null)
                    return (false, "Không tìm thấy danh mục.");

                category.CategoryName = model.CategoryName.Trim();
                category.Slug = slug;
                category.Description = string.IsNullOrWhiteSpace(model.Description) ? null : model.Description.Trim();
                if (imageUrl != null || model.ImageFile == null)
                    category.ImageUrl = imageUrl;
                category.DisplayOrder = model.DisplayOrder;
                category.IsActive = model.IsActive;

                await _context.SaveChangesAsync();
                return (true, "Cập nhật danh mục thành công!");
            }
        }
        catch (Exception ex)
        {
            return (false, $"Lỗi: {ex.Message}");
        }
    }

    public async Task<(bool Success, string Message)> DeleteCategoryAsync(int categoryId)
    {
        try
        {
            var hasProducts = await _context.Products.AnyAsync(p => p.CategoryId == categoryId);
            if (hasProducts)
                return (false, "Không thể xóa danh mục đang có sản phẩm. Vui lòng chuyển hoặc xóa các sản phẩm trước.");

            var category = await _context.Categories.FirstOrDefaultAsync(c => c.CategoryId == categoryId);
            if (category == null)
                return (false, "Không tìm thấy danh mục.");

            _context.Categories.Remove(category);
            await _context.SaveChangesAsync();
            return (true, "Đã xóa danh mục thành công.");
        }
        catch (Exception ex)
        {
            return (false, $"Lỗi khi xóa: {ex.Message}");
        }
    }

    // ─────────────────────────── BRANDS ───────────────────────────

    public async Task<BrandAdminIndexVM> GetBrandListAsync(string? search)
    {
        var query = _context.Brands
            .AsNoTracking()
            .Include(b => b.Products)
            .AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            query = query.Where(b => b.BrandName.Contains(search) || b.Slug.Contains(search));

        var brands = await query
            .OrderBy(b => b.BrandName)
            .Select(b => new BrandAdminListVM
            {
                BrandId = b.BrandId,
                BrandName = b.BrandName,
                Slug = b.Slug,
                LogoUrl = b.LogoUrl,
                Description = b.Description,
                IsActive = b.IsActive,
                ProductCount = b.Products.Count,
                CreatedAt = b.CreatedAt
            })
            .ToListAsync();

        return new BrandAdminIndexVM
        {
            Brands = brands,
            SearchKeyword = search
        };
    }

    public async Task<BrandAdminFormVM?> GetBrandFormAsync(int brandId)
    {
        var brand = await _context.Brands
            .AsNoTracking()
            .FirstOrDefaultAsync(b => b.BrandId == brandId);

        if (brand == null) return null;

        return new BrandAdminFormVM
        {
            BrandId = brand.BrandId,
            BrandName = brand.BrandName,
            Slug = brand.Slug,
            Description = brand.Description,
            LogoUrl = brand.LogoUrl,
            IsActive = brand.IsActive
        };
    }

    public async Task<(bool Success, string Message)> SaveBrandAsync(BrandAdminFormVM model, string webRootPath)
    {
        try
        {
            string? logoUrl = string.IsNullOrWhiteSpace(model.LogoUrl) ? null : model.LogoUrl.Trim();
            if (model.LogoFile != null && model.LogoFile.Length > 0)
            {
                var brandsFolder = Path.Combine(webRootPath, "images", "brands");
                if (!Directory.Exists(brandsFolder))
                    Directory.CreateDirectory(brandsFolder);

                var ext = Path.GetExtension(model.LogoFile.FileName);
                var fileName = $"{Guid.NewGuid()}{ext}";
                var filePath = Path.Combine(brandsFolder, fileName);
                await using var stream = new FileStream(filePath, FileMode.Create);
                await model.LogoFile.CopyToAsync(stream);
                logoUrl = $"/images/brands/{fileName}";
            }

            var slug = string.IsNullOrWhiteSpace(model.Slug)
                ? GenerateSlug(model.BrandName)
                : GenerateSlug(model.Slug);

            var slugExists = await _context.Brands
                .AnyAsync(b => b.Slug == slug && b.BrandId != model.BrandId);

            if (slugExists)
                return (false, $"Slug \"{slug}\" đã tồn tại. Vui lòng chọn tên hoặc slug khác.");

            if (model.BrandId == 0)
            {
                var brand = new Brand
                {
                    BrandName = model.BrandName.Trim(),
                    Slug = slug,
                    LogoUrl = logoUrl,
                    Description = string.IsNullOrWhiteSpace(model.Description) ? null : model.Description.Trim(),
                    IsActive = model.IsActive,
                    CreatedAt = DateTime.Now
                };
                _context.Brands.Add(brand);
                await _context.SaveChangesAsync();
                return (true, "Thêm thương hiệu thành công!");
            }
            else
            {
                var brand = await _context.Brands
                    .FirstOrDefaultAsync(b => b.BrandId == model.BrandId);

                if (brand == null)
                    return (false, "Không tìm thấy thương hiệu.");

                brand.BrandName = model.BrandName.Trim();
                brand.Slug = slug;
                if (logoUrl != null || model.LogoFile == null)
                    brand.LogoUrl = logoUrl;
                brand.Description = string.IsNullOrWhiteSpace(model.Description) ? null : model.Description.Trim();
                brand.IsActive = model.IsActive;

                await _context.SaveChangesAsync();
                return (true, "Cập nhật thương hiệu thành công!");
            }
        }
        catch (Exception ex)
        {
            return (false, $"Lỗi: {ex.Message}");
        }
    }

    public async Task<(bool Success, string Message)> DeleteBrandAsync(int brandId)
    {
        try
        {
            var hasProducts = await _context.Products.AnyAsync(p => p.BrandId == brandId);
            if (hasProducts)
                return (false, "Không thể xóa thương hiệu đang có sản phẩm. Vui lòng chuyển hoặc xóa các sản phẩm trước.");

            var brand = await _context.Brands.FirstOrDefaultAsync(b => b.BrandId == brandId);
            if (brand == null)
                return (false, "Không tìm thấy thương hiệu.");

            _context.Brands.Remove(brand);
            await _context.SaveChangesAsync();
            return (true, "Đã xóa thương hiệu thành công.");
        }
        catch (Exception ex)
        {
            return (false, $"Lỗi khi xóa: {ex.Message}");
        }
    }

    // ─────────────────────────── ORDERS ───────────────────────────

    public async Task<OrderAdminIndexVM> GetOrderListAsync(string? status)
    {
        var query = _context.Orders.AsNoTracking().AsQueryable();

        if (!string.IsNullOrWhiteSpace(status))
            query = query.Where(o => o.OrderStatus == status);

        var orders = await query
            .OrderByDescending(o => o.CreatedAt)
            .Select(o => new OrderAdminListVM
            {
                OrderId = o.OrderId,
                OrderCode = o.OrderCode,
                CustomerName = o.CustomerName,
                CustomerPhone = o.CustomerPhone,
                TotalAmount = o.TotalAmount,
                PaymentMethod = o.PaymentMethod,
                OrderStatus = o.OrderStatus,
                CreatedAt = o.CreatedAt
            })
            .ToListAsync();

        return new OrderAdminIndexVM
        {
            Orders = orders,
            FilterStatus = status
        };
    }

    public async Task<OrderAdminDetailVM?> GetOrderDetailAsync(int orderId)
    {
        var order = await _context.Orders
            .AsNoTracking()
            .Include(o => o.OrderDetails)
                .ThenInclude(od => od.Variant)
            .Include(o => o.User)
            .FirstOrDefaultAsync(o => o.OrderId == orderId);

        if (order == null) return null;

        return new OrderAdminDetailVM
        {
            OrderId = order.OrderId,
            OrderCode = order.OrderCode,
            CustomerName = order.CustomerName,
            CustomerEmail = order.CustomerEmail,
            CustomerPhone = order.CustomerPhone,
            ShippingAddress = order.ShippingAddress,
            Note = order.Note,
            TotalAmount = order.TotalAmount,
            PaymentMethod = order.PaymentMethod,
            PaymentStatus = order.PaymentStatus,
            OrderStatus = order.OrderStatus,
            CreatedAt = order.CreatedAt,
            Items = order.OrderDetails.Select(od => new OrderDetailItemVM
            {
                ProductName = od.ProductName,
                VariantInfo = od.VariantInfo,
                UnitPrice = od.UnitPrice,
                Quantity = od.Quantity,
                SubTotal = od.SubTotal
            }).ToList()
        };
    }

    public async Task<(bool Success, string Message)> UpdateOrderStatusAsync(int orderId, string newStatus)
    {
        await using var transaction = await _context.Database.BeginTransactionAsync();
        try
        {
            var order = await _context.Orders
                .FirstOrDefaultAsync(o => o.OrderId == orderId);

            if (order == null)
            {
                await transaction.RollbackAsync();
                return (false, "Không tìm thấy đơn hàng.");
            }

            // Restore stock if cancelling a non-cancelled order
            if (newStatus == "Cancelled" && order.OrderStatus != "Cancelled")
            {
                var details = await _context.OrderDetails
                    .Where(od => od.OrderId == orderId && od.VariantId.HasValue)
                    .ToListAsync();

                foreach (var detail in details)
                {
                    var variant = await _context.ProductVariants
                        .FirstOrDefaultAsync(v => v.VariantId == detail.VariantId);
                    if (variant != null)
                        variant.StockQuantity += detail.Quantity;
                }
            }

            order.OrderStatus = newStatus;
            order.UpdatedAt = DateTime.Now;

            await _context.SaveChangesAsync();
            await transaction.CommitAsync();
            return (true, "Cập nhật trạng thái đơn hàng thành công.");
        }
        catch (Exception ex)
        {
            await transaction.RollbackAsync();
            return (false, $"Lỗi: {ex.Message}");
        }
    }

    // ─────────────────────────── HELPERS ───────────────────────────

    private static string GenerateSlug(string input)
    {
        // Normalize and remove Vietnamese diacritics
        var normalized = input.Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder();
        foreach (var c in normalized)
        {
            var unicodeCategory = System.Globalization.CharUnicodeInfo.GetUnicodeCategory(c);
            if (unicodeCategory != System.Globalization.UnicodeCategory.NonSpacingMark)
                sb.Append(c);
        }
        var slug = sb.ToString().Normalize(NormalizationForm.FormC).ToLowerInvariant();
        slug = Regex.Replace(slug, @"[^a-z0-9\s-]", "");
        slug = Regex.Replace(slug, @"\s+", "-").Trim('-');
        slug = Regex.Replace(slug, @"-+", "-");
        return slug;
    }
}
