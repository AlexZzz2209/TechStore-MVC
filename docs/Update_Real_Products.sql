-- ============================================================================
-- DỰ ÁN: TECHSTORE - WEBSITE THƯƠNG MẠI ĐIỆN TỬ THIẾT BỊ CÔNG NGHỆ
-- SCRIPT CẬP NHẬT DỮ LIỆU SẢN PHẨM CÔNG NGHỆ THỰC TẾ VIỆT NAM (10 SẢN PHẨM CHUẨN)
-- TƯƠNG THÍCH HOÀN TOÀN VỚI SQL SERVER & AN TOÀN TUYỆT ĐỐI CHO ORDERDETAILS
-- ============================================================================

USE TechStoreDB;
GO

PRINT N'>>> BẮT ĐẦU CẬP NHẬT DỮ LIỆU SẢN PHẨM THỰC TẾ TECHSTORE...';
GO

-- ============================================================================
-- 1. CẬP NHẬT / BỔ SUNG CÁC DANH MỤC SẢN PHẨM (Categories)
-- ============================================================================
-- Danh mục: Laptop
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'laptop')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Laptop', 'laptop', N'Laptop Gaming, Laptop Đồ họa và Văn phòng cao cấp', '/images/categories/laptop.png', 1, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Laptop', 
        Description = N'Laptop Gaming, Laptop Đồ họa và Văn phòng cao cấp', 
        ImageUrl = '/images/categories/laptop.png',
        DisplayOrder = 1, IsActive = 1
    WHERE Slug = 'laptop';
END

-- Danh mục: Điện thoại
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'dien-thoai')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Điện thoại', 'dien-thoai', N'Smartphone Flagship Apple iPhone và Samsung Galaxy chính hãng', '/images/categories/dien-thoai.png', 2, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Điện thoại', 
        Description = N'Smartphone Flagship Apple iPhone và Samsung Galaxy chính hãng', 
        ImageUrl = '/images/categories/dien-thoai.png',
        DisplayOrder = 2, IsActive = 1
    WHERE Slug = 'dien-thoai';
END

-- Danh mục: Chuột Gaming
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'chuot-gaming')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Chuột Gaming', 'chuot-gaming', N'Chuột chơi game không dây và có dây siêu nhẹ, cảm biến chính xác cao', '/images/categories/chuot.png', 3, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Chuột Gaming', 
        Description = N'Chuột chơi game không dây và có dây siêu nhẹ, cảm biến chính xác cao', 
        ImageUrl = '/images/categories/chuot.png',
        DisplayOrder = 3, IsActive = 1
    WHERE Slug = 'chuot-gaming';
END

-- Danh mục: Bàn phím cơ
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'ban-phim-co')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Bàn phím cơ', 'ban-phim-co', N'Bàn phím cơ Custom cao cấp, không dây, hot-swap cho game thủ và lập trình viên', '/images/categories/ban-phim.png', 4, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Bàn phím cơ', 
        Description = N'Bàn phím cơ Custom cao cấp, không dây, hot-swap cho game thủ và lập trình viên', 
        ImageUrl = '/images/categories/ban-phim.png',
        DisplayOrder = 4, IsActive = 1
    WHERE Slug = 'ban-phim-co';
END

-- Danh mục: Tai nghe
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'tai-nghe')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Tai nghe', 'tai-nghe', N'Tai nghe chụp tai chống ồn chủ động ANC, âm thanh phòng thu Hi-Res', '/images/categories/tai-nghe.png', 5, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Tai nghe', 
        Description = N'Tai nghe chụp tai chống ồn chủ động ANC, âm thanh phòng thu Hi-Res', 
        ImageUrl = '/images/categories/tai-nghe.png',
        DisplayOrder = 5, IsActive = 1
    WHERE Slug = 'tai-nghe';
END

-- Danh mục: Phụ kiện
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'phu-kien')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES (N'Phụ kiện', 'phu-kien', N'Cáp sạc, dock sạc nhanh, lót chuột eSports và linh phụ kiện công nghệ', '/images/categories/phu-kien.png', 6, 1);
END
ELSE
BEGIN
    UPDATE dbo.Categories 
    SET CategoryName = N'Phụ kiện', 
        Description = N'Cáp sạc, dock sạc nhanh, lót chuột eSports và linh phụ kiện công nghệ', 
        ImageUrl = '/images/categories/phu-kien.png',
        DisplayOrder = 6, IsActive = 1
    WHERE Slug = 'phu-kien';
END
GO

-- ============================================================================
-- 2. CẬP NHẬT / BỔ SUNG CÁC THƯƠNG HIỆU (Brands)
-- ============================================================================
-- Thương hiệu: ASUS
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'asus')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'ASUS', 'asus', '/images/brands/asus.png', N'Thương hiệu hàng đầu về bo mạch chủ, laptop và thiết bị Gaming ROG', 1);
END

-- Thương hiệu: MSI
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'msi')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'MSI', 'msi', '/images/brands/msi.png', N'Thương hiệu công nghệ Gaming danh tiếng toàn cầu với biểu tượng rồng đỏ', 1);
END

-- Thương hiệu: Logitech
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'logitech')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'Logitech', 'logitech', '/images/brands/logitech.png', N'Tập đoàn công nghệ phụ kiện ngoại vi và thiết bị chơi game số 1 thế giới', 1);
END

-- Thương hiệu: Apple
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'apple')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'Apple', 'apple', '/images/brands/apple.png', N'Thương hiệu công nghệ hàng đầu thế giới với hệ sinh thái MacBook, iPhone, iPad, AirPods đẳng cấp', 1);
END
ELSE
BEGIN
    UPDATE dbo.Brands 
    SET BrandName = N'Apple', LogoUrl = '/images/brands/apple.png',
        Description = N'Thương hiệu công nghệ hàng đầu thế giới với hệ sinh thái MacBook, iPhone, iPad, AirPods đẳng cấp', IsActive = 1
    WHERE Slug = 'apple';
END

-- Thương hiệu: Samsung
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'samsung')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'Samsung', 'samsung', '/images/brands/samsung.png', N'Tập đoàn công nghệ tiên phong toàn cầu dẫn đầu về màn hình và thiết bị Galaxy tích hợp AI', 1);
END
ELSE
BEGIN
    UPDATE dbo.Brands 
    SET BrandName = N'Samsung', LogoUrl = '/images/brands/samsung.png',
        Description = N'Tập đoàn công nghệ tiên phong toàn cầu dẫn đầu về màn hình và thiết bị Galaxy tích hợp AI', IsActive = 1
    WHERE Slug = 'samsung';
END

-- Thương hiệu: Keychron
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'keychron')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES (N'Keychron', 'keychron', '/images/brands/keychron.png', N'Thương hiệu bàn phím cơ không dây Custom cao cấp hàng đầu cho macOS và Windows', 1);
END
ELSE
BEGIN
    UPDATE dbo.Brands 
    SET BrandName = N'Keychron', LogoUrl = '/images/brands/keychron.png',
        Description = N'Thương hiệu bàn phím cơ không dây Custom cao cấp hàng đầu cho macOS và Windows', IsActive = 1
    WHERE Slug = 'keychron';
END
GO

-- ============================================================================
-- 3. CẬP NHẬT 10 SẢN PHẨM THỰC TẾ CHI TIẾT
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 1: Laptop ASUS ROG Strix G16 (2024) G614JVR
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Laptop ASUS ROG Strix G16 (2024) G614JVR',
        'asus-rog-strix-g16-2024',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        N'Laptop Gaming đỉnh cao trang bị CPU Intel Core thế hệ 14 mới nhất, card đồ họa RTX 40 Series cùng màn hình ROG Nebula 240Hz 2.5K siêu mượt.',
        N'<p>ASUS ROG Strix G16 2024 mang đến sức mạnh vượt trội cho game thủ và chuyên gia sáng tạo nội dung với hệ thống tản nhiệt 3 quạt thông minh kèm kim loại lỏng Conductonaut Extreme. Khung máy phong cách Cyberpunk hầm hố kết hợp dải đèn LED RGB gầm máy sống động, hỗ trợ tối đa cho các trận chiến eSports đỉnh cao.</p>',
        '/images/products/asus-rog-strix-g16.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Laptop ASUS ROG Strix G16 (2024) G614JVR',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        ShortDescription = N'Laptop Gaming đỉnh cao trang bị CPU Intel Core thế hệ 14 mới nhất, card đồ họa RTX 40 Series cùng màn hình ROG Nebula 240Hz 2.5K siêu mượt.',
        FullDescription = N'<p>ASUS ROG Strix G16 2024 mang đến sức mạnh vượt trội cho game thủ và chuyên gia sáng tạo nội dung với hệ thống tản nhiệt 3 quạt thông minh kèm kim loại lỏng Conductonaut Extreme. Khung máy phong cách Cyberpunk hầm hố kết hợp dải đèn LED RGB gầm máy sống động, hỗ trợ tối đa cho các trận chiến eSports đỉnh cao.</p>',
        MainImageUrl = '/images/products/asus-rog-strix-g16.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'asus-rog-strix-g16-2024';
END

-- Biến thể của ROG Strix G16 (Cập nhật hoặc thêm mới an toàn không phá vỡ OrderDetails)
IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ROG-G16-I7-4060')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Xám Eclipse Gray', Configuration = N'Core i7-14650HX / 16GB RAM / 512GB SSD / RTX 4060 8GB',
        Price = 39990000, OriginalPrice = 43990000, StockQuantity = 15, ImageUrl = '/images/products/asus-rog-strix-g16-gray.svg', IsActive = 1
    WHERE Sku = 'ROG-G16-I7-4060';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), 'ROG-G16-I7-4060', N'Xám Eclipse Gray', N'Core i7-14650HX / 16GB RAM / 512GB SSD / RTX 4060 8GB', 39990000, 43990000, 15, '/images/products/asus-rog-strix-g16-gray.svg', 1);
END

IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ROG-G16-I9-4070')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Xám Eclipse Gray', Configuration = N'Core i9-14900HX / 32GB RAM / 1TB SSD / RTX 4070 8GB',
        Price = 52990000, OriginalPrice = 56990000, StockQuantity = 8, ImageUrl = '/images/products/asus-rog-strix-g16-gray.svg', IsActive = 1
    WHERE Sku = 'ROG-G16-I9-4070';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), 'ROG-G16-I9-4070', N'Xám Eclipse Gray', N'Core i9-14900HX / 32GB RAM / 1TB SSD / RTX 4070 8GB', 52990000, 56990000, 8, '/images/products/asus-rog-strix-g16-gray.svg', 1);
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ROG-G16-I9-4080')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), 'ROG-G16-I9-4080', N'Xanh Volt Green', N'Core i9-14900HX / 32GB RAM / 2TB SSD / RTX 4080 12GB', 64990000, 69990000, 5, '/images/products/asus-rog-strix-g16-green.svg', 1);
END

-- Thông số kỹ thuật cho ROG Strix G16
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Bộ vi xử lý', N'CPU', N'Intel Core i7-14650HX / i9-14900HX (up to 5.8GHz, 24 nhân 32 luồng)', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Bộ nhớ trong', N'RAM', N'16GB / 32GB DDR5 5600MHz (2 khe, nâng cấp tối đa 64GB)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Ổ cứng', N'Lưu trữ SSD', N'512GB / 1TB / 2TB PCIe 4.0 NVMe M.2 SSD (2 khe M.2)', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Đồ họa', N'VGA Card', N'NVIDIA GeForce RTX 4060 / 4070 / 4080 GDDR6 (TGP tối đa 175W)', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Màn hình', N'Kích thước & Tần số', N'16 inch QHD+ (2560 x 1600) 16:10, 240Hz, 100% DCI-P3, ROG Nebula Display', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Kết nối & Pin', N'Pin & Sạc', N'4-cell 90WHrs Li-ion, sạc nhanh 50% trong 30 phút, nguồn 280W / 330W', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Tổng quan', N'Trọng lượng', N'2.50 kg, khung viền hợp kim gia cường phong cách Cyberpunk', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 2: Laptop Apple MacBook Pro 14 inch M3 Pro (2024)
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Laptop Apple MacBook Pro 14 inch M3 Pro (2024)',
        'macbook-pro-14-m3-pro',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        N'Siêu phẩm máy trạm di động chuyên nghiệp trang bị chip Apple M3 Pro đột phá, màn hình Liquid Retina XDR 120Hz và thời lượng pin kỷ lục đến 18 giờ.',
        N'<p>MacBook Pro 14 inch M3 Pro được chế tác từ vỏ nhôm unibody màu Space Black chống bám vân tay tinh tế. Chip M3 Pro với kiến trúc đồ họa Dynamic Caching thế hệ mới, hỗ trợ Ray Tracing tốc độ cao bằng phần cứng, lý tưởng cho lập trình viên, dựng phim 4K/8K và thiết kế đồ họa chuyên nghiệp.</p>',
        '/images/products/macbook-pro-14.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Laptop Apple MacBook Pro 14 inch M3 Pro (2024)',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        ShortDescription = N'Siêu phẩm máy trạm di động chuyên nghiệp trang bị chip Apple M3 Pro đột phá, màn hình Liquid Retina XDR 120Hz và thời lượng pin kỷ lục đến 18 giờ.',
        FullDescription = N'<p>MacBook Pro 14 inch M3 Pro được chế tác từ vỏ nhôm unibody màu Space Black chống bám vân tay tinh tế. Chip M3 Pro với kiến trúc đồ họa Dynamic Caching thế hệ mới, hỗ trợ Ray Tracing tốc độ cao bằng phần cứng, lý tưởng cho lập trình viên, dựng phim 4K/8K và thiết kế đồ họa chuyên nghiệp.</p>',
        MainImageUrl = '/images/products/macbook-pro-14.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'macbook-pro-14-m3-pro';
END

-- Biến thể MacBook Pro 14
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'MBP14-M3P-18-512-BLK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), 'MBP14-M3P-18-512-BLK', N'Đen Không Gian (Space Black)', N'Apple M3 Pro 11-core CPU / 14-core GPU / 18GB Unified RAM / 512GB SSD', 49490000, 52990000, 14, '/images/products/macbook-pro-14-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 49490000, OriginalPrice = 52990000, StockQuantity = 14, ImageUrl = '/images/products/macbook-pro-14-black.svg' 
    WHERE Sku = 'MBP14-M3P-18-512-BLK';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'MBP14-M3P-18-512-SLV')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), 'MBP14-M3P-18-512-SLV', N'Bạc (Silver)', N'Apple M3 Pro 11-core CPU / 14-core GPU / 18GB Unified RAM / 512GB SSD', 49490000, 52990000, 10, '/images/products/macbook-pro-14-silver.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 49490000, OriginalPrice = 52990000, StockQuantity = 10, ImageUrl = '/images/products/macbook-pro-14-silver.svg' 
    WHERE Sku = 'MBP14-M3P-18-512-SLV';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'MBP14-M3P-36-1TB-BLK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), 'MBP14-M3P-36-1TB-BLK', N'Đen Không Gian (Space Black)', N'Apple M3 Pro 12-core CPU / 18-core GPU / 36GB Unified RAM / 1TB SSD', 62990000, 67990000, 7, '/images/products/macbook-pro-14-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 62990000, OriginalPrice = 67990000, StockQuantity = 7, ImageUrl = '/images/products/macbook-pro-14-black.svg' 
    WHERE Sku = 'MBP14-M3P-36-1TB-BLK';
END

-- Thông số kỹ thuật cho MacBook Pro 14
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Bộ vi xử lý', N'CPU', N'Apple M3 Pro (11 lõi hoặc 12 lõi hiệu năng cao, băng thông bộ nhớ 150GB/s)', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Đồ họa', N'GPU', N'14 lõi hoặc 18 lõi GPU, hỗ trợ dò tia Ray Tracing và Dynamic Caching', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Bộ nhớ trong', N'Unified Memory', N'18GB / 36GB Unified Memory thống nhất tốc độ cao', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Ổ cứng', N'Lưu trữ SSD', N'512GB / 1TB SSD NVMe tốc độ đọc ghi lên đến 7400MB/s', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Màn hình', N'Liquid Retina XDR', N'14.2 inch (3024 x 1964) ProMotion 120Hz, độ sáng đỉnh 1600 nits XDR, 1 tỷ màu', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Cổng giao tiếp & Pin', N'Pin & Cổng kết nối', N'Pin 70Wh (lên đến 18 giờ phát video), 3x Thunderbolt 4, HDMI, khe thẻ SDXC, sạc MagSafe 3', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'macbook-pro-14-m3-pro'), N'Tổng quan', N'Trọng lượng', N'1.61 kg, vỏ nhôm tái chế 100% nguyên khối siêu bền bỉ', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 3: Laptop MSI Katana 15 B13VGK
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Laptop MSI Katana 15 B13VGK',
        'msi-katana-15-b13vgk',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'msi'),
        N'Thanh kiếm sắc bén trong phân khúc Gaming tầm trung, trang bị vi xử lý Intel Core i7 thế hệ 13 và card đồ họa mạnh mẽ.',
        N'<p>MSI Katana 15 được thiết kế như lưỡi gươm samurai sắc bén, tối ưu hóa tản nhiệt Cooler Boost 5 cùng bàn phím LED RGB 4 vùng sống động hỗ trợ tối đa cho các trận game căng thẳng.</p>',
        '/images/products/msi-katana-15.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Laptop MSI Katana 15 B13VGK',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'msi'),
        ShortDescription = N'Thanh kiếm sắc bén trong phân khúc Gaming tầm trung, trang bị vi xử lý Intel Core i7 thế hệ 13 và card đồ họa mạnh mẽ.',
        FullDescription = N'<p>MSI Katana 15 được thiết kế như lưỡi gươm samurai sắc bén, tối ưu hóa tản nhiệt Cooler Boost 5 cùng bàn phím LED RGB 4 vùng sống động hỗ trợ tối đa cho các trận game căng thẳng.</p>',
        MainImageUrl = '/images/products/msi-katana-15.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'msi-katana-15-b13vgk';
END

-- Biến thể MSI Katana 15
IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'MSI-KATANA-I7-4060')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Đen Nhám (Core Black)', Configuration = N'Core i7-13620H / 16GB RAM / 1TB SSD / RTX 4060 8GB',
        Price = 28990000, OriginalPrice = 32990000, StockQuantity = 18, ImageUrl = '/images/products/msi-katana-15-black.svg', IsActive = 1
    WHERE Sku = 'MSI-KATANA-I7-4060';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), 'MSI-KATANA-I7-4060', N'Đen Nhám (Core Black)', N'Core i7-13620H / 16GB RAM / 1TB SSD / RTX 4060 8GB', 28990000, 32990000, 18, '/images/products/msi-katana-15-black.svg', 1);
END

IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'MSI-KATANA-I7-4070')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Đen Nhám (Core Black)', Configuration = N'Core i7-13620H / 32GB RAM / 1TB SSD / RTX 4070 8GB',
        Price = 34490000, OriginalPrice = 38490000, StockQuantity = 9, ImageUrl = '/images/products/msi-katana-15-black.svg', IsActive = 1
    WHERE Sku = 'MSI-KATANA-I7-4070';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), 'MSI-KATANA-I7-4070', N'Đen Nhám (Core Black)', N'Core i7-13620H / 32GB RAM / 1TB SSD / RTX 4070 8GB', 34490000, 38490000, 9, '/images/products/msi-katana-15-black.svg', 1);
END

-- Thông số kỹ thuật cho MSI Katana 15
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bộ vi xử lý', N'CPU', N'Intel Core i7-13620H (10 nhân, 16 luồng, ép xung tối đa 4.90 GHz, 24MB Cache)', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bộ nhớ trong', N'RAM', N'16GB / 32GB DDR5 5200MHz (2 khe cắm, hỗ trợ tối đa 64GB)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Ổ cứng', N'Lưu trữ SSD', N'1TB NVMe PCIe Gen4 M.2 SSD tốc độ cao', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Đồ họa', N'VGA Card', N'NVIDIA GeForce RTX 4060 / 4070 8GB GDDR6 (TGP 105W với Dynamic Boost)', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Màn hình', N'Kích thước & Tần số', N'15.6 inch FHD (1920x1080), 144Hz, tấm nền IPS-Level góc nhìn rộng', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bàn phím & Tản nhiệt', N'Bàn phím & Làm mát', N'LED RGB 4 vùng phím gõ êm; Tản nhiệt Cooler Boost 5 với 2 quạt 6 ống đồng', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Tổng quan', N'Pin & Trọng lượng', N'Pin 3-cell 53.5Whr, trọng lượng 2.25 kg', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 4: Điện thoại Apple iPhone 16 Pro Max
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'iphone-16-pro-max')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Điện thoại Apple iPhone 16 Pro Max',
        'iphone-16-pro-max',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'dien-thoai'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        N'Flagship đỉnh cao công nghệ 2024 với khung viền Titan chuẩn hàng không vũ trụ, chip A18 Pro mạnh nhất thế giới, nút Điều Khiển Camera chuyên nghiệp.',
        N'<p>iPhone 16 Pro Max sở hữu màn hình Super Retina XDR 6.9 inch viền mỏng kỷ lục, tần số quét ProMotion 120Hz mượt mà. Hệ thống ba camera Fusion 48MP zoom quang học 5x sắc nét kết hợp nút Điều Khiển Camera (Camera Control) cảm ứng lực giúp ghi lại từng khoảnh khắc điện ảnh sống động.</p>',
        '/images/products/iphone-16-pro-max.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Điện thoại Apple iPhone 16 Pro Max',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'dien-thoai'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        ShortDescription = N'Flagship đỉnh cao công nghệ 2024 với khung viền Titan chuẩn hàng không vũ trụ, chip A18 Pro mạnh nhất thế giới, nút Điều Khiển Camera chuyên nghiệp.',
        FullDescription = N'<p>iPhone 16 Pro Max sở hữu màn hình Super Retina XDR 6.9 inch viền mỏng kỷ lục, tần số quét ProMotion 120Hz mượt mà. Hệ thống ba camera Fusion 48MP zoom quang học 5x sắc nét kết hợp nút Điều Khiển Camera (Camera Control) cảm ứng lực giúp ghi lại từng khoảnh khắc điện ảnh sống động.</p>',
        MainImageUrl = '/images/products/iphone-16-pro-max.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'iphone-16-pro-max';
END

-- Biến thể iPhone 16 Pro Max
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'IP16PM-256-DESERT')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), 'IP16PM-256-DESERT', N'Titan Sa Mạc (Desert Titanium)', N'256GB / 8GB RAM / Apple A18 Pro 3nm', 34490000, 36990000, 25, '/images/products/iphone-16-pro-max-desert.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 34490000, OriginalPrice = 36990000, StockQuantity = 25, ImageUrl = '/images/products/iphone-16-pro-max-desert.svg' 
    WHERE Sku = 'IP16PM-256-DESERT';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'IP16PM-256-NATURAL')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), 'IP16PM-256-NATURAL', N'Titan Tự Nhiên (Natural Titanium)', N'256GB / 8GB RAM / Apple A18 Pro 3nm', 34490000, 36990000, 20, '/images/products/iphone-16-pro-max-natural.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 34490000, OriginalPrice = 36990000, StockQuantity = 20, ImageUrl = '/images/products/iphone-16-pro-max-natural.svg' 
    WHERE Sku = 'IP16PM-256-NATURAL';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'IP16PM-512-BLACK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), 'IP16PM-512-BLACK', N'Titan Đen (Black Titanium)', N'512GB / 8GB RAM / Apple A18 Pro 3nm', 40490000, 43990000, 12, '/images/products/iphone-16-pro-max-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 40490000, OriginalPrice = 43990000, StockQuantity = 12, ImageUrl = '/images/products/iphone-16-pro-max-black.svg' 
    WHERE Sku = 'IP16PM-512-BLACK';
END

-- Thông số kỹ thuật cho iPhone 16 Pro Max
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Màn hình', N'Công nghệ & Kích thước', N'6.9 inch Super Retina XDR OLED, ProMotion 120Hz, độ sáng ngoài trời 2000 nits, Dynamic Island', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Bộ vi xử lý', N'Chipset', N'Apple A18 Pro (tiến trình 3nm thế hệ thứ 2, 6 lõi CPU, 6 lõi GPU, 16 lõi Neural Engine)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Camera sau', N'Hệ thống Pro Camera', N'Camera chính Fusion 48MP OIS cảm biến dịch chuyển, 48MP Ultra Wide, 12MP Telephoto zoom quang 5x', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Camera trước & Nút bấm', N'Tính năng độc quyền', N'TrueDepth 12MP có FaceID; Nút Tác vụ (Action Button) và Điều Khiển Camera (Camera Control)', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Pin & Sạc', N'Thời lượng pin', N'Lên đến 33 giờ xem video liên tục, sạc nhanh không dây MagSafe 25W và cổng USB-C chuẩn 3.0', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Độ bền', N'Chuẩn kháng nước & Vỏ', N'Kháng nước IP68 (ngâm nước 6m trong 30 phút), mặt kính Ceramic Shield thế hệ mới nhất', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'iphone-16-pro-max'), N'Hệ điều hành', N'OS', N'iOS 18 tích hợp hệ thống trí tuệ nhân tạo Apple Intelligence toàn diện', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 5: Điện thoại Samsung Galaxy S24 Ultra 5G
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Điện thoại Samsung Galaxy S24 Ultra 5G',
        'samsung-galaxy-s24-ultra',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'dien-thoai'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'samsung'),
        N'Siêu phẩm AI Phone dẫn đầu kỷ nguyên công nghệ: khung viền Titan siêu bền, chip Snapdragon 8 Gen 3 for Galaxy, camera 200MP và bút S Pen thần thánh.',
        N'<p>Galaxy S24 Ultra khai mở kỷ nguyên mới với bộ công cụ Galaxy AI đỉnh cao (Khoanh vùng tìm kiếm đa năng, Phiên dịch trực tiếp cuộc gọi, Trợ lý chat thông minh). Màn hình phẳng 6.8 inch Dynamic AMOLED 2X độ sáng kỷ lục 2600 nits phủ kính Corning Gorilla Armor chống chói tối ưu trải nghiệm thị giác ngoài trời.</p>',
        '/images/products/samsung-galaxy-s24-ultra.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Điện thoại Samsung Galaxy S24 Ultra 5G',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'dien-thoai'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'samsung'),
        ShortDescription = N'Siêu phẩm AI Phone dẫn đầu kỷ nguyên công nghệ: khung viền Titan siêu bền, chip Snapdragon 8 Gen 3 for Galaxy, camera 200MP và bút S Pen thần thánh.',
        FullDescription = N'<p>Galaxy S24 Ultra khai mở kỷ nguyên mới với bộ công cụ Galaxy AI đỉnh cao (Khoanh vùng tìm kiếm đa năng, Phiên dịch trực tiếp cuộc gọi, Trợ lý chat thông minh). Màn hình phẳng 6.8 inch Dynamic AMOLED 2X độ sáng kỷ lục 2600 nits phủ kính Corning Gorilla Armor chống chói tối ưu trải nghiệm thị giác ngoài trời.</p>',
        MainImageUrl = '/images/products/samsung-galaxy-s24-ultra.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'samsung-galaxy-s24-ultra';
END

-- Biến thể Galaxy S24 Ultra
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'SGS24U-256-GRAY')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), 'SGS24U-256-GRAY', N'Xám Titan (Titanium Gray)', N'12GB RAM / 256GB ROM / Snapdragon 8 Gen 3 for Galaxy', 28990000, 33990000, 22, '/images/products/samsung-s24-ultra-gray.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 28990000, OriginalPrice = 33990000, StockQuantity = 22, ImageUrl = '/images/products/samsung-s24-ultra-gray.svg' 
    WHERE Sku = 'SGS24U-256-GRAY';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'SGS24U-512-BLACK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), 'SGS24U-512-BLACK', N'Đen Titan (Titanium Black)', N'12GB RAM / 512GB ROM / Snapdragon 8 Gen 3 for Galaxy', 32990000, 37490000, 15, '/images/products/samsung-s24-ultra-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 32990000, OriginalPrice = 37490000, StockQuantity = 15, ImageUrl = '/images/products/samsung-s24-ultra-black.svg' 
    WHERE Sku = 'SGS24U-512-BLACK';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'SGS24U-512-VIOLET')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), 'SGS24U-512-VIOLET', N'Tím Titan (Titanium Violet)', N'12GB RAM / 512GB ROM / Snapdragon 8 Gen 3 for Galaxy', 32990000, 37490000, 10, '/images/products/samsung-s24-ultra-violet.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 32990000, OriginalPrice = 37490000, StockQuantity = 10, ImageUrl = '/images/products/samsung-s24-ultra-violet.svg' 
    WHERE Sku = 'SGS24U-512-VIOLET';
END

-- Thông số kỹ thuật cho Galaxy S24 Ultra
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Màn hình', N'Công nghệ hiển thị', N'6.8 inch QHD+ Dynamic AMOLED 2X, tần số quét 1-120Hz thích ứng, độ sáng 2600 nits, kính Corning Armor', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Bộ vi xử lý', N'Chipset & RAM', N'Qualcomm Snapdragon 8 Gen 3 for Galaxy (4nm) / 12GB RAM LPDDR5X', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Camera sau', N'Hệ thống Quad Camera', N'200MP chính OIS + 50MP Periscope zoom quang 5x (10x quang chất lượng cao) + 10MP Tele 3x + 12MP Góc siêu rộng', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Bút cảm ứng', N'S Pen tích hợp', N'Bút S Pen thần thánh tích hợp trong thân máy với độ trễ 2.8ms hỗ trợ ghi chú và vẽ phác thảo AI', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Pin & Sạc', N'Dung lượng Pin', N'5000 mAh, hỗ trợ sạc siêu nhanh 45W, sạc không dây 15W và chia sẻ pin không dây', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Tính năng AI', N'Galaxy AI', N'Khoanh vùng tìm kiếm Circle to Search, Trợ lý Note, Phiên dịch cuộc gọi trực tiếp hai chiều không cần mạng', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'samsung-galaxy-s24-ultra'), N'Hệ điều hành', N'OS & Cập nhật', N'Android 14 One UI 6.1 (Cam kết hỗ trợ cập nhật phần mềm và bảo mật 7 năm liên tục)', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 6: Chuột Gaming Không Dây Logitech G Pro X Superlight 2
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Chuột Gaming Không Dây Logitech G Pro X Superlight 2',
        'logitech-g-pro-x-superlight-2',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'chuot-gaming'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'logitech'),
        N'Biểu tượng chuột eSports thế hệ mới: siêu nhẹ chỉ 60g, cảm biến HERO 2 độ chính xác sub-micron và switch lai cơ quang LIGHTFORCE.',
        N'<p>Logitech G Pro X Superlight 2 là lựa chọn hàng đầu của các game thủ FPS chuyên nghiệp trên toàn thế giới với kết nối không dây Lightspeed tần số 2000Hz (2K) siêu mượt và thời lượng pin vượt bậc lên đến 95 giờ.</p>',
        '/images/products/logitech-gpx2.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Chuột Gaming Không Dây Logitech G Pro X Superlight 2',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'chuot-gaming'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'logitech'),
        ShortDescription = N'Biểu tượng chuột eSports thế hệ mới: siêu nhẹ chỉ 60g, cảm biến HERO 2 độ chính xác sub-micron và switch lai cơ quang LIGHTFORCE.',
        FullDescription = N'<p>Logitech G Pro X Superlight 2 là lựa chọn hàng đầu của các game thủ FPS chuyên nghiệp trên toàn thế giới với kết nối không dây Lightspeed tần số 2000Hz (2K) siêu mượt và thời lượng pin vượt bậc lên đến 95 giờ.</p>',
        MainImageUrl = '/images/products/logitech-gpx2.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'logitech-g-pro-x-superlight-2';
END

-- Biến thể Logitech G Pro X Superlight 2
IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'LOGI-GPX2-BLK')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Đen (Black)', Configuration = N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g',
        Price = 3490000, OriginalPrice = 3890000, StockQuantity = 25, ImageUrl = '/images/products/logitech-gpx2-black.svg', IsActive = 1
    WHERE Sku = 'LOGI-GPX2-BLK';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-BLK', N'Đen (Black)', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3490000, 3890000, 25, '/images/products/logitech-gpx2-black.svg', 1);
END

IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'LOGI-GPX2-WHT')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Trắng (White)', Configuration = N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g',
        Price = 3490000, OriginalPrice = 3890000, StockQuantity = 20, ImageUrl = '/images/products/logitech-gpx2-white.svg', IsActive = 1
    WHERE Sku = 'LOGI-GPX2-WHT';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-WHT', N'Trắng (White)', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3490000, 3890000, 20, '/images/products/logitech-gpx2-white.svg', 1);
END

IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'LOGI-GPX2-PNK')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Hồng Magenta', Configuration = N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g',
        Price = 3590000, OriginalPrice = 3990000, StockQuantity = 15, ImageUrl = '/images/products/logitech-gpx2-pink.svg', IsActive = 1
    WHERE Sku = 'LOGI-GPX2-PNK';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-PNK', N'Hồng Magenta', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3590000, 3990000, 15, '/images/products/logitech-gpx2-pink.svg', 1);
END

-- Thông số kỹ thuật cho Logitech GPX2
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Cảm biến', N'Loại cảm biến', N'HERO 2 Cảm biến quang học eSports thế hệ mới', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Cảm biến', N'Độ phân giải DPI', N'100 – 32.000 DPI (hơn 500 IPS, gia tốc tối đa 40G)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Switch phím', N'Loại Switch', N'LIGHTFORCE Hybrid Optical-Mechanical Switches (Switch lai cơ - quang)', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Kết nối', N'Chuẩn kết nối', N'Không dây LIGHTSPEED (Polling rate 2000Hz / 0.5ms) & Cáp USB-C', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Pin & Trọng lượng', N'Thời lượng pin', N'Lên đến 95 giờ chuyển động liên tục không gián đoạn', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Pin & Trọng lượng', N'Khối lượng', N'Chỉ 60g (Siêu nhẹ khung vỏ kín không đục lỗ)', 6);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 7: Chuột Gaming ASUS ROG Gladius III Wireless AimPoint
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Chuột Gaming ASUS ROG Gladius III Wireless AimPoint',
        'asus-rog-gladius-iii-wireless-aimpoint',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'chuot-gaming'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        N'Chuột gaming công thái học cao cấp với cảm biến quang học AimPoint 36.000 DPI, 3 chế độ kết nối và socket switch thay thế tiện lợi.',
        N'<p>ASUS ROG Gladius III Wireless AimPoint sở hữu trọng lượng nhẹ 79g, thiết kế công thái học cổ điển ôm trọn tay cầm, kèm theo switch Push-Fit Socket II độc quyền cho phép tự do mod switch cơ hoặc switch quang theo ý thích.</p>',
        '/images/products/asus-rog-gladius3.svg',
        0,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Chuột Gaming ASUS ROG Gladius III Wireless AimPoint',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'chuot-gaming'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        ShortDescription = N'Chuột gaming công thái học cao cấp với cảm biến quang học AimPoint 36.000 DPI, 3 chế độ kết nối và socket switch thay thế tiện lợi.',
        FullDescription = N'<p>ASUS ROG Gladius III Wireless AimPoint sở hữu trọng lượng nhẹ 79g, thiết kế công thái học cổ điển ôm trọn tay cầm, kèm theo switch Push-Fit Socket II độc quyền cho phép tự do mod switch cơ hoặc switch quang theo ý thích.</p>',
        MainImageUrl = '/images/products/asus-rog-gladius3.svg',
        IsFeatured = 0,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint';
END

-- Biến thể ROG Gladius III AimPoint
IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ASUS-GLADIUS3-BLK')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Đen Moonlight Black', Configuration = N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync',
        Price = 2390000, OriginalPrice = 2790000, StockQuantity = 20, ImageUrl = '/images/products/asus-gladius3-black.svg', IsActive = 1
    WHERE Sku = 'ASUS-GLADIUS3-BLK';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), 'ASUS-GLADIUS3-BLK', N'Đen Moonlight Black', N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync', 2390000, 2790000, 20, '/images/products/asus-gladius3-black.svg', 1);
END

IF EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ASUS-GLADIUS3-WHT')
BEGIN
    UPDATE dbo.ProductVariants
    SET Color = N'Trắng Moonlight White', Configuration = N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync',
        Price = 2490000, OriginalPrice = 2890000, StockQuantity = 16, ImageUrl = '/images/products/asus-gladius3-white.svg', IsActive = 1
    WHERE Sku = 'ASUS-GLADIUS3-WHT';
END
ELSE
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), 'ASUS-GLADIUS3-WHT', N'Trắng Moonlight White', N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync', 2490000, 2890000, 16, '/images/products/asus-gladius3-white.svg', 1);
END

-- Thông số kỹ thuật cho ROG Gladius III AimPoint
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Cảm biến', N'Loại cảm biến', N'ROG AimPoint Optical Sensor độc quyền', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Cảm biến', N'Độ phân giải DPI', N'100 – 36.000 DPI (sai số < 1% CPI, 650 IPS, 50G)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Switch phím', N'Thiết kế Switch', N'ROG Micro Switches (tuổi thọ 70 triệu lần nhấn) kèm socket Push-Fit Socket II tháo lắp nóng', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Kết nối', N'Chế độ kết nối', N'Tri-mode: 2.4GHz RF, Bluetooth 5.2 và Cáp USB ROG Paracord bọc dù', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Pin & Trọng lượng', N'Thời lượng pin', N'Lên đến 119 giờ ở chế độ không dây 2.4GHz', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Pin & Trọng lượng', N'Khối lượng', N'79g (Thiết kế công thái học cao cấp dành riêng cho game thủ tay phải)', 6);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 8: Bàn phím cơ không dây Keychron Q1 Pro QMK/VIA
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Bàn phím cơ không dây Keychron Q1 Pro QMK/VIA',
        'keychron-q1-pro-qmk-via',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'ban-phim-co'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'keychron'),
        N'Bàn phím cơ Custom cao cấp 75% vỏ nhôm CNC nguyên khối, cấu trúc Double-Gasket êm tai, kết nối Bluetooth 5.1 và núm xoay đa năng tùy biến VIA.',
        N'<p>Keychron Q1 Pro là dòng bàn phím cơ không dây cao cấp nhất cho cả Mac và Windows. Thân vỏ gia công tỉ mỉ từ nhôm 6063 CNC, sơn tĩnh điện anodized cao cấp kết hợp đệm tiêu âm Double-Gasket mang lại cảm giác gõ đầm chắc, âm thanh gõ trầm ấm và hoàn toàn không bị vang rỗng.</p>',
        '/images/products/keychron-q1-pro.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Bàn phím cơ không dây Keychron Q1 Pro QMK/VIA',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'ban-phim-co'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'keychron'),
        ShortDescription = N'Bàn phím cơ Custom cao cấp 75% vỏ nhôm CNC nguyên khối, cấu trúc Double-Gasket êm tai, kết nối Bluetooth 5.1 và núm xoay đa năng tùy biến VIA.',
        FullDescription = N'<p>Keychron Q1 Pro là dòng bàn phím cơ không dây cao cấp nhất cho cả Mac và Windows. Thân vỏ gia công tỉ mỉ từ nhôm 6063 CNC, sơn tĩnh điện anodized cao cấp kết hợp đệm tiêu âm Double-Gasket mang lại cảm giác gõ đầm chắc, âm thanh gõ trầm ấm và hoàn toàn không bị vang rỗng.</p>',
        MainImageUrl = '/images/products/keychron-q1-pro.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'keychron-q1-pro-qmk-via';
END

-- Biến thể Keychron Q1 Pro
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'KC-Q1P-RED-BLK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), 'KC-Q1P-RED-BLK', N'Đen Carbon (Carbon Black)', N'Keychron K Pro Red Switch (Linear) / Layout 75% / Vỏ Nhôm CNC', 4590000, 4990000, 18, '/images/products/keychron-q1-pro-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 4590000, OriginalPrice = 4990000, StockQuantity = 18, ImageUrl = '/images/products/keychron-q1-pro-black.svg' 
    WHERE Sku = 'KC-Q1P-RED-BLK';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'KC-Q1P-BRN-SLV')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), 'KC-Q1P-BRN-SLV', N'Xám Bạc (Silver Grey)', N'Keychron K Pro Brown Switch (Tactile) / Layout 75% / Vỏ Nhôm CNC', 4590000, 4990000, 15, '/images/products/keychron-q1-pro-silver.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 4590000, OriginalPrice = 4990000, StockQuantity = 15, ImageUrl = '/images/products/keychron-q1-pro-silver.svg' 
    WHERE Sku = 'KC-Q1P-BRN-SLV';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'KC-Q1P-BLU-WHT')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), 'KC-Q1P-BLU-WHT', N'Trắng Ngọc (Shell White)', N'Keychron K Pro Banana Switch (Tactile êm) / Layout 75% / Vỏ Nhôm CNC', 4690000, 5190000, 10, '/images/products/keychron-q1-pro-white.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 4690000, OriginalPrice = 5190000, StockQuantity = 10, ImageUrl = '/images/products/keychron-q1-pro-white.svg' 
    WHERE Sku = 'KC-Q1P-BLU-WHT';
END

-- Thông số kỹ thuật cho Keychron Q1 Pro
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Thiết kế & Khung vỏ', N'Chất liệu vỏ', N'Nhôm nguyên khối 6063 CNC gia công cao cấp, núm xoay Aluminum xoay mượt mà', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Cấu trúc đệm', N'Cấu trúc Gasket', N'Double-Gasket Design kết hợp mút tiêu âm Poron và foam đáy silicon chống vang rỗng', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Kết nối', N'Phương thức kết nối', N'Không dây Bluetooth 5.1 (kết nối tối đa 3 thiết bị) & Cáp Type-C rời mạ vàng', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Tính năng Custom', N'Phần mềm tùy biến', N'Hỗ trợ QMK/VIA lập trình từng phím, marco và chỉnh núm xoay không cần cài driver', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Switch & Mạch', N'Hot-swap & Keycap', N'Mạch xuôi Hot-swap 5-pin hỗ trợ mọi loại switch; Keycap KSA PBT Double-shot chống bóng', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Pin', N'Dung lượng Pin', N'Pin sạc 4000mAh lên đến 300 giờ gõ (khi tắt LED) hoặc 100 giờ với LED RGB rực rỡ', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'keychron-q1-pro-qmk-via'), N'Tổng quan', N'Trọng lượng', N'Khoảng 1.73 kg (Cực kỳ đầm chắc, giữ vững trên bàn làm việc khi gõ nhanh)', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 9: Bàn phím cơ ASUS ROG Azoth 75% Wireless OLED
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Bàn phím cơ ASUS ROG Azoth 75% Wireless OLED',
        'asus-rog-azoth-75-wireless-oled',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'ban-phim-co'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        N'Bàn phím cơ Gaming 75% tối thượng với màn hình OLED 2 inch, núm xoay 3 chiều, đệm Gasket mount 3 lớp silicon và switch ROG NX lube sẵn.',
        N'<p>ASUS ROG Azoth kết hợp hoàn hảo giữa thế giới bàn phím Custom cao cấp và hiệu năng Gaming eSports đỉnh cao. Màn hình OLED mini 2 inch hiển thị thông số CPU, nhiệt độ hoặc ảnh GIF sinh động. Đi kèm công nghệ kết nối siêu tốc ROG SpeedNova 2.4GHz không độ trễ và bộ phụ kiện tra dầu (lube kit) DIY chuyên nghiệp.</p>',
        '/images/products/asus-rog-azoth.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Bàn phím cơ ASUS ROG Azoth 75% Wireless OLED',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'ban-phim-co'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        ShortDescription = N'Bàn phím cơ Gaming 75% tối thượng với màn hình OLED 2 inch, núm xoay 3 chiều, đệm Gasket mount 3 lớp silicon và switch ROG NX lube sẵn.',
        FullDescription = N'<p>ASUS ROG Azoth kết hợp hoàn hảo giữa thế giới bàn phím Custom cao cấp và hiệu năng Gaming eSports đỉnh cao. Màn hình OLED mini 2 inch hiển thị thông số CPU, nhiệt độ hoặc ảnh GIF sinh động. Đi kèm công nghệ kết nối siêu tốc ROG SpeedNova 2.4GHz không độ trễ và bộ phụ kiện tra dầu (lube kit) DIY chuyên nghiệp.</p>',
        MainImageUrl = '/images/products/asus-rog-azoth.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'asus-rog-azoth-75-wireless-oled';
END

-- Biến thể ROG Azoth
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ROG-AZOTH-RED-BLK')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), 'ROG-AZOTH-RED-BLK', N'Đen Gunmetal', N'ROG NX Snow Linear Switch / Màn hình OLED 2" / Gasket Mount 3 lớp', 5990000, 6690000, 12, '/images/products/asus-rog-azoth-black.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 5990000, OriginalPrice = 6690000, StockQuantity = 12, ImageUrl = '/images/products/asus-rog-azoth-black.svg' 
    WHERE Sku = 'ROG-AZOTH-RED-BLK';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'ROG-AZOTH-STORM-WHT')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), 'ROG-AZOTH-STORM-WHT', N'Trắng Moonlight White', N'ROG NX Storm Clicky Switch / Màn hình OLED 2" / Gasket Mount 3 lớp', 6290000, 6990000, 8, '/images/products/asus-rog-azoth-white.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 6290000, OriginalPrice = 6990000, StockQuantity = 8, ImageUrl = '/images/products/asus-rog-azoth-white.svg' 
    WHERE Sku = 'ROG-AZOTH-STORM-WHT';
END

-- Thông số kỹ thuật cho ROG Azoth
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Màn hình hiển thị', N'Màn hình OLED & Núm vặn', N'Màn hình OLED 2 inch hiển thị trạng thái hệ thống, bài hát và núm vặn 3 chiều tiện lợi', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Cấu trúc đệm', N'Cấu trúc Gasket mount', N'Gasket đệm silicon cùng 3 lớp mút tiêu âm PORON cao cấp triệt tiêu tối đa tiếng ồn lọc cọc', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Switch & Lube', N'Loại Switch cơ học', N'Switch ROG NX được tra dầu (lube) sẵn từ nhà máy, hỗ trợ Hot-swap thay thế switch 3-pin & 5-pin', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Kết nối', N'Ba chế độ Tri-mode', N'ROG SpeedNova không dây 2.4GHz siêu trễ thấp, Bluetooth kết nối 3 thiết bị và Type-C có dây', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Keycap', N'Chất liệu Keycap', N'ROG PBT Doubleshot bền bỉ chống bám mồ hôi và phai màu', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Pin', N'Thời lượng pin', N'Lên đến hơn 2.000 giờ sử dụng ở chế độ không dây 2.4GHz (khi tắt OLED và LED RGB)', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-azoth-75-wireless-oled'), N'Tổng quan', N'Trọng lượng & Phụ kiện', N'1.18 kg; Tặng kèm bộ kit lube switch DIY chuyên nghiệp gồm dầu Krytox GPL-205-GD0', 7);
GO

-- ----------------------------------------------------------------------------
-- SẢN PHẨM 10: Tai nghe không dây Apple AirPods Max (USB-C)
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Tai nghe không dây Apple AirPods Max (USB-C)',
        'apple-airpods-max-usbc',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'tai-nghe'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        N'Tai nghe chống ồn chủ động ANC chuẩn studio, âm thanh vòm Spatial Audio theo dõi chuyển động đầu, khung thép không gỉ cùng cổng sạc USB-C hiện đại.',
        N'<p>Apple AirPods Max mang đến trải nghiệm âm thanh Hi-Fi đỉnh cao với màng loa dynamic 40mm do Apple tự thiết kế chống méo tiếng < 1%. Khung headband bằng lưới đan thoáng khí giảm áp lực lên đỉnh đầu, đệm tai mút hoạt tính cách âm thụ động hoàn hảo cùng vi xử lý Apple H1 kép khử ồn ấn tượng.</p>',
        '/images/products/apple-airpods-max.svg',
        1,
        1
    );
END
ELSE
BEGIN
    UPDATE dbo.Products 
    SET ProductName = N'Tai nghe không dây Apple AirPods Max (USB-C)',
        CategoryId = (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'tai-nghe'),
        BrandId = (SELECT BrandId FROM dbo.Brands WHERE Slug = 'apple'),
        ShortDescription = N'Tai nghe chống ồn chủ động ANC chuẩn studio, âm thanh vòm Spatial Audio theo dõi chuyển động đầu, khung thép không gỉ cùng cổng sạc USB-C hiện đại.',
        FullDescription = N'<p>Apple AirPods Max mang đến trải nghiệm âm thanh Hi-Fi đỉnh cao với màng loa dynamic 40mm do Apple tự thiết kế chống méo tiếng < 1%. Khung headband bằng lưới đan thoáng khí giảm áp lực lên đỉnh đầu, đệm tai mút hoạt tính cách âm thụ động hoàn hảo cùng vi xử lý Apple H1 kép khử ồn ấn tượng.</p>',
        MainImageUrl = '/images/products/apple-airpods-max.svg',
        IsFeatured = 1,
        IsActive = 1,
        UpdatedAt = GETDATE()
    WHERE Slug = 'apple-airpods-max-usbc';
END

-- Biến thể AirPods Max USB-C
IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'APM-USBC-MIDNIGHT')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), 'APM-USBC-MIDNIGHT', N'Đen Ánh Tối (Midnight)', N'Âm thanh Spatial Audio / Chống ồn ANC / Cổng sạc USB-C', 13190000, 14490000, 16, '/images/products/airpods-max-midnight.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 13190000, OriginalPrice = 14490000, StockQuantity = 16, ImageUrl = '/images/products/airpods-max-midnight.svg' 
    WHERE Sku = 'APM-USBC-MIDNIGHT';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'APM-USBC-STARLIGHT')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), 'APM-USBC-STARLIGHT', N'Ánh Sao (Starlight)', N'Âm thanh Spatial Audio / Chống ồn ANC / Cổng sạc USB-C', 13190000, 14490000, 14, '/images/products/airpods-max-starlight.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 13190000, OriginalPrice = 14490000, StockQuantity = 14, ImageUrl = '/images/products/airpods-max-starlight.svg' 
    WHERE Sku = 'APM-USBC-STARLIGHT';
END

IF NOT EXISTS (SELECT 1 FROM dbo.ProductVariants WHERE Sku = 'APM-USBC-BLUE')
BEGIN
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES ((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), 'APM-USBC-BLUE', N'Xanh Da Trời (Blue)', N'Âm thanh Spatial Audio / Chống ồn ANC / Cổng sạc USB-C', 13190000, 14490000, 9, '/images/products/airpods-max-blue.svg', 1);
END
ELSE
BEGIN
    UPDATE dbo.ProductVariants 
    SET Price = 13190000, OriginalPrice = 14490000, StockQuantity = 9, ImageUrl = '/images/products/airpods-max-blue.svg' 
    WHERE Sku = 'APM-USBC-BLUE';
END

-- Thông số kỹ thuật cho AirPods Max USB-C
DELETE FROM dbo.ProductSpecs WHERE ProductId = (SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc');
INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
VALUES 
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Bộ vi xử lý âm thanh', N'Chip xử lý', N'Chip âm thanh Apple H1 kép trên mỗi củ tai, 10 lõi xử lý âm thanh điện toán độc quyền', 1),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Chống ồn & Xuyên âm', N'Công nghệ chống ồn', N'Chống ồn chủ động ANC chuẩn studio chuyên nghiệp và Chế độ Xuyên âm (Transparency mode)', 2),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Âm học', N'Màng loa Driver', N'Màng loa dynamic 40mm do Apple tự thiết kế chống méo hài âm tổng thể dưới 1%', 3),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Hiệu ứng không gian', N'Spatial Audio', N'Âm thanh vòm Spatial Audio với tính năng theo dõi cử động đầu linh hoạt cá nhân hóa', 4),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Kết nối & Sạc', N'Cổng sạc & Bluetooth', N'Cổng sạc hiện đại USB-C; Kết nối Bluetooth 5.0 chuyển đổi mượt mà trong hệ sinh thái Apple', 5),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Pin', N'Thời lượng pin', N'Lên đến 20 giờ phát nhạc hoặc đàm thoại khi bật ANC; Sạc nhanh 5 phút nghe được 1.5 giờ', 6),
((SELECT ProductId FROM dbo.Products WHERE Slug = 'apple-airpods-max-usbc'), N'Thiết kế & Trọng lượng', N'Chất liệu & Khối lượng', N'384.8g; Chụp tai nhôm anodized, khung thép không gỉ bọc lưới đan thoáng khí tối đa', 7);
GO

PRINT N'>>> HOÀN TẤT CẬP NHẬT 10 SẢN PHẨM CÔNG NGHỆ THỰC TẾ CHO TECHSTORE THÀNH CÔNG!';
GO
