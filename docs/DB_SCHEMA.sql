-- ============================================================================
-- DỰ ÁN: TECHSTORE - WEBSITE THƯƠNG MẠI ĐIỆN TỬ THIẾT BỊ CÔNG NGHỆ
-- TÀI LIỆU CẤU TRÚC CƠ SỞ DỮ LIỆU (DATABASE SCHEMA)
-- HỆ QUẢN TRỊ CSDL: MICROSOFT SQL SERVER
-- ============================================================================

-- Tạo Database nếu chưa tồn tại
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = N'TechStoreDB')
BEGIN
    CREATE DATABASE TechStoreDB;
END
GO

USE TechStoreDB;
GO

-- ============================================================================
-- 1. BẢNG Users (Người dùng & Quản trị viên)
-- ============================================================================
IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        UserId INT IDENTITY(1,1) NOT NULL,
        FullName NVARCHAR(100) NOT NULL,
        Email VARCHAR(150) NOT NULL,
        PasswordHash VARCHAR(256) NOT NULL,
        PhoneNumber VARCHAR(20) NULL,
        Address NVARCHAR(255) NULL,
        Role VARCHAR(20) NOT NULL CONSTRAINT DF_Users_Role DEFAULT ('Customer'), -- 'Admin', 'Customer'
        IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT (1),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT (GETDATE()),
        UpdatedAt DATETIME2 NULL,

        CONSTRAINT PK_Users PRIMARY KEY CLUSTERED (UserId ASC),
        CONSTRAINT UQ_Users_Email UNIQUE NONCLUSTERED (Email ASC)
    );
END
GO

-- ============================================================================
-- 2. BẢNG Categories (Danh mục sản phẩm)
-- ============================================================================
IF OBJECT_ID(N'dbo.Categories', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Categories (
        CategoryId INT IDENTITY(1,1) NOT NULL,
        CategoryName NVARCHAR(100) NOT NULL,
        Slug VARCHAR(120) NOT NULL,
        Description NVARCHAR(500) NULL,
        ImageUrl NVARCHAR(255) NULL,
        DisplayOrder INT NOT NULL CONSTRAINT DF_Categories_DisplayOrder DEFAULT (0),
        IsActive BIT NOT NULL CONSTRAINT DF_Categories_IsActive DEFAULT (1),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Categories_CreatedAt DEFAULT (GETDATE()),

        CONSTRAINT PK_Categories PRIMARY KEY CLUSTERED (CategoryId ASC),
        CONSTRAINT UQ_Categories_Slug UNIQUE NONCLUSTERED (Slug ASC)
    );
END
GO

-- ============================================================================
-- 3. BẢNG Brands (Thương hiệu sản phẩm)
-- ============================================================================
IF OBJECT_ID(N'dbo.Brands', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Brands (
        BrandId INT IDENTITY(1,1) NOT NULL,
        BrandName NVARCHAR(100) NOT NULL,
        Slug VARCHAR(120) NOT NULL,
        LogoUrl NVARCHAR(255) NULL,
        Description NVARCHAR(500) NULL,
        IsActive BIT NOT NULL CONSTRAINT DF_Brands_IsActive DEFAULT (1),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Brands_CreatedAt DEFAULT (GETDATE()),

        CONSTRAINT PK_Brands PRIMARY KEY CLUSTERED (BrandId ASC),
        CONSTRAINT UQ_Brands_Slug UNIQUE NONCLUSTERED (Slug ASC)
    );
END
GO

-- ============================================================================
-- 4. BẢNG Products (Sản phẩm gốc)
-- ============================================================================
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products (
        ProductId INT IDENTITY(1,1) NOT NULL,
        ProductName NVARCHAR(200) NOT NULL,
        Slug VARCHAR(250) NOT NULL,
        CategoryId INT NOT NULL,
        BrandId INT NOT NULL,
        ShortDescription NVARCHAR(500) NULL,
        FullDescription NVARCHAR(MAX) NULL,
        MainImageUrl NVARCHAR(255) NULL,
        IsFeatured BIT NOT NULL CONSTRAINT DF_Products_IsFeatured DEFAULT (0),
        IsActive BIT NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT (1),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Products_CreatedAt DEFAULT (GETDATE()),
        UpdatedAt DATETIME2 NULL,

        CONSTRAINT PK_Products PRIMARY KEY CLUSTERED (ProductId ASC),
        CONSTRAINT UQ_Products_Slug UNIQUE NONCLUSTERED (Slug ASC),
        CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryId) 
            REFERENCES dbo.Categories (CategoryId) ON DELETE CASCADE,
        CONSTRAINT FK_Products_Brands FOREIGN KEY (BrandId) 
            REFERENCES dbo.Brands (BrandId) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX IX_Products_CategoryId ON dbo.Products(CategoryId);
    CREATE NONCLUSTERED INDEX IX_Products_BrandId ON dbo.Products(BrandId);
END
GO

-- ============================================================================
-- 5. BẢNG ProductVariants (Biến thể cấu hình / màu sắc / giá tiền)
-- ============================================================================
IF OBJECT_ID(N'dbo.ProductVariants', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProductVariants (
        VariantId INT IDENTITY(1,1) NOT NULL,
        ProductId INT NOT NULL,
        Sku VARCHAR(50) NOT NULL,
        Color NVARCHAR(50) NULL,
        Configuration NVARCHAR(150) NULL, -- Ví dụ: "Core i7 / 16GB / 512GB SSD / RTX 4060"
        Price DECIMAL(18,2) NOT NULL,
        OriginalPrice DECIMAL(18,2) NULL,
        StockQuantity INT NOT NULL CONSTRAINT DF_ProductVariants_Stock DEFAULT (0),
        ImageUrl NVARCHAR(255) NULL,
        IsActive BIT NOT NULL CONSTRAINT DF_ProductVariants_IsActive DEFAULT (1),
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_ProductVariants_CreatedAt DEFAULT (GETDATE()),

        CONSTRAINT PK_ProductVariants PRIMARY KEY CLUSTERED (VariantId ASC),
        CONSTRAINT UQ_ProductVariants_Sku UNIQUE NONCLUSTERED (Sku ASC),
        CONSTRAINT FK_ProductVariants_Products FOREIGN KEY (ProductId) 
            REFERENCES dbo.Products (ProductId) ON DELETE CASCADE,
        CONSTRAINT CK_ProductVariants_Price CHECK (Price >= 0),
        CONSTRAINT CK_ProductVariants_OriginalPrice CHECK (OriginalPrice IS NULL OR OriginalPrice >= 0),
        CONSTRAINT CK_ProductVariants_Stock CHECK (StockQuantity >= 0)
    );

    CREATE NONCLUSTERED INDEX IX_ProductVariants_ProductId ON dbo.ProductVariants(ProductId);
END
GO

-- ============================================================================
-- 6. BẢNG ProductSpecs (Thông số kỹ thuật chi tiết)
-- ============================================================================
IF OBJECT_ID(N'dbo.ProductSpecs', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProductSpecs (
        SpecId INT IDENTITY(1,1) NOT NULL,
        ProductId INT NOT NULL,
        SpecGroup NVARCHAR(50) NOT NULL, -- Ví dụ: "Bộ vi xử lý", "Màn hình", "Cảm biến"
        SpecName NVARCHAR(100) NOT NULL,  -- Ví dụ: "CPU", "RAM", "Độ phân giải", "Thời lượng pin"
        SpecValue NVARCHAR(255) NOT NULL, -- Ví dụ: "Intel Core i7-14650HX", "16GB DDR5 5600MHz"
        DisplayOrder INT NOT NULL CONSTRAINT DF_ProductSpecs_DisplayOrder DEFAULT (0),

        CONSTRAINT PK_ProductSpecs PRIMARY KEY CLUSTERED (SpecId ASC),
        CONSTRAINT FK_ProductSpecs_Products FOREIGN KEY (ProductId) 
            REFERENCES dbo.Products (ProductId) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX IX_ProductSpecs_ProductId ON dbo.ProductSpecs(ProductId);
END
GO

-- ============================================================================
-- 7. BẢNG Orders (Đơn đặt hàng)
-- ============================================================================
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        OrderId INT IDENTITY(1,1) NOT NULL,
        OrderCode VARCHAR(30) NOT NULL, -- Mã đơn hiển thị (ví dụ: TS-20261114-0001)
        UserId INT NULL, -- Cho phép khách vãng lai (Guest) không cần đăng nhập
        CustomerName NVARCHAR(100) NOT NULL,
        CustomerEmail VARCHAR(150) NOT NULL,
        CustomerPhone VARCHAR(20) NOT NULL,
        ShippingAddress NVARCHAR(255) NOT NULL,
        Note NVARCHAR(500) NULL,
        TotalAmount DECIMAL(18,2) NOT NULL,
        PaymentMethod VARCHAR(20) NOT NULL, -- 'COD', 'VietQR'
        PaymentStatus VARCHAR(20) NOT NULL CONSTRAINT DF_Orders_PaymentStatus DEFAULT ('Pending'), -- 'Pending', 'Paid', 'Failed'
        OrderStatus VARCHAR(30) NOT NULL CONSTRAINT DF_Orders_OrderStatus DEFAULT ('Pending'), -- 'Pending', 'Confirmed', 'Shipping', 'Completed', 'Cancelled'
        CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Orders_CreatedAt DEFAULT (GETDATE()),
        UpdatedAt DATETIME2 NULL,

        CONSTRAINT PK_Orders PRIMARY KEY CLUSTERED (OrderId ASC),
        CONSTRAINT UQ_Orders_OrderCode UNIQUE NONCLUSTERED (OrderCode ASC),
        CONSTRAINT FK_Orders_Users FOREIGN KEY (UserId) 
            REFERENCES dbo.Users (UserId) ON DELETE SET NULL,
        CONSTRAINT CK_Orders_TotalAmount CHECK (TotalAmount >= 0),
        CONSTRAINT CK_Orders_PaymentMethod CHECK (PaymentMethod IN ('COD', 'VietQR')),
        CONSTRAINT CK_Orders_PaymentStatus CHECK (PaymentStatus IN ('Pending', 'Paid', 'Failed')),
        CONSTRAINT CK_Orders_OrderStatus CHECK (OrderStatus IN ('Pending', 'Confirmed', 'Shipping', 'Completed', 'Cancelled'))
    );

    CREATE NONCLUSTERED INDEX IX_Orders_UserId ON dbo.Orders(UserId);
    CREATE NONCLUSTERED INDEX IX_Orders_OrderStatus ON dbo.Orders(OrderStatus);
END
GO

-- ============================================================================
-- 8. BẢNG OrderDetails (Chi tiết mặt hàng trong đơn hàng)
-- ============================================================================
IF OBJECT_ID(N'dbo.OrderDetails', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderDetails (
        OrderDetailId INT IDENTITY(1,1) NOT NULL,
        OrderId INT NOT NULL,
        VariantId INT NULL,
        ProductName NVARCHAR(200) NOT NULL, -- Lưu snapshot đề phòng sản phẩm bị sửa tên
        VariantInfo NVARCHAR(200) NULL,    -- Lưu snapshot cấu hình & màu sắc tại thời điểm mua
        UnitPrice DECIMAL(18,2) NOT NULL,  -- Giá bán tại thời điểm đặt hàng
        Quantity INT NOT NULL,
        SubTotal AS (UnitPrice * Quantity) PERSISTED,

        CONSTRAINT PK_OrderDetails PRIMARY KEY CLUSTERED (OrderDetailId ASC),
        CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderId) 
            REFERENCES dbo.Orders (OrderId) ON DELETE CASCADE,
        CONSTRAINT FK_OrderDetails_ProductVariants FOREIGN KEY (VariantId) 
            REFERENCES dbo.ProductVariants (VariantId) ON DELETE SET NULL,
        CONSTRAINT CK_OrderDetails_UnitPrice CHECK (UnitPrice >= 0),
        CONSTRAINT CK_OrderDetails_Quantity CHECK (Quantity > 0)
    );

    CREATE NONCLUSTERED INDEX IX_OrderDetails_OrderId ON dbo.OrderDetails(OrderId);
END
GO

-- ============================================================================
-- DỮ LIỆU MẪU THỰC TẾ (SAMPLE DATA)
-- 2 Danh mục: Laptop, Chuột Gaming
-- 3 Thương hiệu: MSI, ASUS, Logitech
-- 4 Sản phẩm có đầy đủ biến thể cấu hình / màu sắc và thông số kỹ thuật
-- Tuyệt đối không dùng DECLARE @... biến cục bộ, dùng SELECT trực tiếp
-- ============================================================================

-- 1. Thêm Người dùng mẫu (Admin & Khách hàng)
-- Mật khẩu mặc định băm giả lập: "Admin@123" và "Customer@123"
IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Email = 'admin@techstore.vn')
BEGIN
    INSERT INTO dbo.Users (FullName, Email, PasswordHash, PhoneNumber, Address, Role, IsActive, CreatedAt)
    VALUES 
    (N'Quản Trị Viên TechStore', 'admin@techstore.vn', '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0901234567', N'123 Đường Công Nghệ, Quận 1, TP. Hồ Chí Minh', 'Admin', 1, GETDATE()),
    (N'Nguyễn Văn Khách', 'khachhang@gmail.com', '$2a$11$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0987654321', N'456 Đường Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh', 'Customer', 1, GETDATE());
END

-- 2. Thêm 2 Danh mục: Laptop, Chuột Gaming
IF NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE Slug = 'laptop')
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Slug, Description, ImageUrl, DisplayOrder, IsActive)
    VALUES 
    (N'Laptop', 'laptop', N'Laptop Gaming, Laptop Đồ họa và Văn phòng cao cấp', '/images/categories/laptop.png', 1, 1),
    (N'Chuột Gaming', 'chuot-gaming', N'Chuột chơi game không dây và có dây siêu nhẹ, cảm biến chính xác cao', '/images/categories/mouse.png', 2, 1);
END

-- 3. Thêm 3 Thương hiệu: MSI, ASUS, Logitech
IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Slug = 'asus')
BEGIN
    INSERT INTO dbo.Brands (BrandName, Slug, LogoUrl, Description, IsActive)
    VALUES 
    (N'ASUS', 'asus', '/images/brands/asus.png', N'Thương hiệu hàng đầu về bo mạch chủ, laptop và thiết bị Gaming ROG', 1),
    (N'MSI', 'msi', '/images/brands/msi.png', N'Thương hiệu công nghệ Gaming danh tiếng toàn cầu với biểu tượng rồng đỏ', 1),
    (N'Logitech', 'logitech', '/images/brands/logitech.png', N'Tập đoàn công nghệ phụ kiện ngoại vi và thiết bị chơi game số 1 thế giới', 1);
END

-- ----------------------------------------------------------------------------
-- Sản phẩm 1: Laptop ASUS ROG Strix G16 (2024) G614JVR
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024')
BEGIN
    INSERT INTO dbo.Products (ProductName, Slug, CategoryId, BrandId, ShortDescription, FullDescription, MainImageUrl, IsFeatured, IsActive)
    VALUES (
        N'Laptop ASUS ROG Strix G16 (2024) G614JVR',
        'asus-rog-strix-g16-2024',
        (SELECT CategoryId FROM dbo.Categories WHERE Slug = 'laptop'),
        (SELECT BrandId FROM dbo.Brands WHERE Slug = 'asus'),
        N'Laptop Gaming đỉnh cao trang bị CPU Intel thế hệ 14 mới nhất, card đồ họa RTX 40 Series cùng màn hình ROG Nebula 240Hz sắc nét.',
        N'<p>ASUS ROG Strix G16 2024 mang đến sức mạnh vượt trội cho game thủ và chuyên gia sáng tạo nội dung với hệ thống tản nhiệt 3 quạt thông minh, khung máy phong cách Cyberpunk và hiệu năng bền bỉ.</p>',
        '/images/products/asus-rog-strix-g16.jpg',
        1,
        1
    );

    -- Biến thể cấu hình & màu sắc cho ROG Strix G16
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), 'ROG-G16-I7-4060', N'Xám Eclipse Gray', N'Core i7-14650HX / 16GB RAM / 512GB SSD / RTX 4060 8GB', 39990000, 43990000, 15, '/images/products/asus-rog-strix-g16-gray.jpg', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), 'ROG-G16-I9-4070', N'Xám Eclipse Gray', N'Core i9-14900HX / 32GB RAM / 1TB SSD / RTX 4070 8GB', 52990000, 56990000, 8, '/images/products/asus-rog-strix-g16-gray.jpg', 1);

    -- Thông số kỹ thuật cho ROG Strix G16
    INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Bộ vi xử lý', N'CPU', N'Intel Core i7-14650HX / i9-14900HX (up to 5.8GHz)', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Bộ nhớ trong', N'RAM', N'16GB / 32GB DDR5 5600MHz (2 khe, nâng cấp tối đa 64GB)', 2),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Ổ cứng', N'Lưu trữ', N'512GB / 1TB PCIe 4.0 NVMe M.2 SSD (2 khe M.2)', 3),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Đồ họa', N'VGA', N'NVIDIA GeForce RTX 4060 / RTX 4070 8GB GDDR6 (TGP 140W)', 4),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Màn hình', N'Kích thước & Tần số', N'16 inch QHD+ (2560 x 1600) 16:10, 240Hz, 100% DCI-P3, ROG Nebula Display', 5),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Kết nối & Pin', N'Cổng giao tiếp', N'1x Thunderbolt 4, 1x USB-C 3.2 Gen 2, 2x USB-A 3.2, 1x HDMI 2.1, 1x LAN RJ45', 6),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Kết nối & Pin', N'Pin', N'4-cell 90WHrs Li-ion, sạc nhanh 50% trong 30 phút', 7),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-strix-g16-2024'), N'Tổng quan', N'Trọng lượng', N'2.50 kg', 8);
END

-- ----------------------------------------------------------------------------
-- Sản phẩm 2: Laptop MSI Katana 15 B13VGK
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
        '/images/products/msi-katana-15.jpg',
        1,
        1
    );

    -- Biến thể cấu hình & màu sắc cho MSI Katana 15
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), 'MSI-KATANA-I7-4060', N'Đen Nhám Core Black', N'Core i7-13620H / 16GB RAM / 1TB SSD / RTX 4060 8GB', 29490000, 32990000, 20, '/images/products/msi-katana-15-black.jpg', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), 'MSI-KATANA-I7-4070', N'Đen Nhám Core Black', N'Core i7-13620H / 16GB RAM / 1TB SSD / RTX 4070 8GB', 34990000, 38990000, 10, '/images/products/msi-katana-15-black.jpg', 1);

    -- Thông số kỹ thuật cho MSI Katana 15
    INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bộ vi xử lý', N'CPU', N'Intel Core i7-13620H (10 nhân, 16 luồng, up to 4.90 GHz)', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bộ nhớ trong', N'RAM', N'16GB (2x8GB) DDR5 5200MHz', 2),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Ổ cứng', N'Lưu trữ', N'1TB NVMe PCIe Gen4 SSD', 3),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Đồ họa', N'VGA', N'NVIDIA GeForce RTX 4060 / RTX 4070 8GB GDDR6 (TGP 105W)', 4),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Màn hình', N'Kích thước & Tần số', N'15.6 inch FHD (1920x1080), 144Hz, IPS-Level viền mỏng', 5),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Bàn phím & Âm thanh', N'Bàn phím', N'RGB 4 vùng phím gõ êm, cụm phím WASD nổi bật', 6),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Kết nối & Pin', N'Pin', N'3-cell, 53.5Whr Li-Polymer', 7),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'msi-katana-15-b13vgk'), N'Tổng quan', N'Trọng lượng', N'2.25 kg', 8);
END

-- ----------------------------------------------------------------------------
-- Sản phẩm 3: Chuột Gaming Logitech G Pro X Superlight 2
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
        '/images/products/logitech-gpx2.jpg',
        1,
        1
    );

    -- Biến thể màu sắc cho Logitech G Pro X Superlight 2
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-BLK', N'Đen (Black)', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3490000, 3890000, 50, '/images/products/logitech-gpx2-black.jpg', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-WHT', N'Trắng (White)', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3490000, 3890000, 45, '/images/products/logitech-gpx2-white.jpg', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), 'LOGI-GPX2-PNK', N'Hồng (Magenta)', N'HERO 2 32K DPI / Lightspeed 2K / Siêu nhẹ 60g', 3590000, 3990000, 25, '/images/products/logitech-gpx2-pink.jpg', 1);

    -- Thông số kỹ thuật cho Logitech G Pro X Superlight 2
    INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Cảm biến', N'Loại cảm biến', N'HERO 2 Cảm biến quang học thế hệ mới', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Cảm biến', N'Độ phân giải DPI', N'100 – 32.000 DPI (hơn 500 IPS, gia tốc 40G)', 2),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Switch phím', N'Loại Switch', N'LIGHTFORCE Hybrid Optical-Mechanical Switches', 3),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Kết nối', N'Chuẩn kết nối', N'Không dây LIGHTSPEED (Polling rate 2000Hz) & Cáp USB-C', 4),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Pin & Trọng lượng', N'Thời lượng pin', N'Lên đến 95 giờ chuyển động liên tục', 5),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'logitech-g-pro-x-superlight-2'), N'Pin & Trọng lượng', N'Khối lượng', N'60g (Siêu nhẹ không đục lỗ)', 6);
END

-- ----------------------------------------------------------------------------
-- Sản phẩm 4: Chuột Gaming ASUS ROG Gladius III Wireless AimPoint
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
        '/images/products/asus-rog-gladius3.jpg',
        1,
        1
    );

    -- Biến thể màu sắc cho ROG Gladius III AimPoint
    INSERT INTO dbo.ProductVariants (ProductId, Sku, Color, Configuration, Price, OriginalPrice, StockQuantity, ImageUrl, IsActive)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), 'ASUS-GLADIUS3-BLK', N'Đen Moonlight Black', N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync', 2390000, 2790000, 30, '/images/products/asus-gladius3-black.jpg', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), 'ASUS-GLADIUS3-WHT', N'Trắng Moonlight White', N'AimPoint 36K DPI / Tri-Mode / 79g / Aura Sync', 2490000, 2890000, 20, '/images/products/asus-gladius3-white.jpg', 1);

    -- Thông số kỹ thuật cho ROG Gladius III AimPoint
    INSERT INTO dbo.ProductSpecs (ProductId, SpecGroup, SpecName, SpecValue, DisplayOrder)
    VALUES 
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Cảm biến', N'Loại cảm biến', N'ROG AimPoint Optical Sensor', 1),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Cảm biến', N'Độ phân giải DPI', N'100 – 36.000 DPI (sai số < 1% CPI, 650 IPS, 50G)', 2),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Switch phím', N'Thiết kế Switch', N'ROG Micro Switches (Tuổi thọ 70 triệu lần nhấn) kèm Push-Fit Socket II', 3),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Kết nối', N'Chế độ kết nối', N'Tri-mode: 2.4GHz RF, Bluetooth 5.2, Cáp USB ROG Paracord', 4),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Pin & Trọng lượng', N'Thời lượng pin', N'Lên đến 119 giờ ở chế độ 2.4GHz không LED', 5),
    ((SELECT ProductId FROM dbo.Products WHERE Slug = 'asus-rog-gladius-iii-wireless-aimpoint'), N'Pin & Trọng lượng', N'Khối lượng', N'79g (Thiết kế công thái học chuyên game thủ)', 6);
END

-- ----------------------------------------------------------------------------
-- 5. Thêm Đơn hàng mẫu & Chi tiết đơn hàng để kiểm thử
-- ----------------------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM dbo.Orders WHERE OrderCode = 'TS-20261114-0001')
BEGIN
    INSERT INTO dbo.Orders (
        OrderCode, UserId, CustomerName, CustomerEmail, CustomerPhone, ShippingAddress, 
        Note, TotalAmount, PaymentMethod, PaymentStatus, OrderStatus, CreatedAt
    )
    VALUES (
        'TS-20261114-0001',
        (SELECT TOP 1 UserId FROM dbo.Users WHERE Email = 'khachhang@gmail.com'),
        N'Nguyễn Văn Khách',
        'khachhang@gmail.com',
        '0987654321',
        N'456 Đường Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh',
        N'Giao giờ hành chính, gọi trước khi giao 15 phút',
        43480000,
        'VietQR',
        'Paid',
        'Confirmed',
        DATEADD(HOUR, -2, GETDATE())
    );

    INSERT INTO dbo.OrderDetails (OrderId, VariantId, ProductName, VariantInfo, UnitPrice, Quantity)
    VALUES 
    (
        (SELECT OrderId FROM dbo.Orders WHERE OrderCode = 'TS-20261114-0001'), 
        (SELECT VariantId FROM dbo.ProductVariants WHERE Sku = 'ROG-G16-I7-4060'), 
        N'Laptop ASUS ROG Strix G16 (2024) G614JVR', 
        N'Xám Eclipse Gray - Core i7-14650HX / 16GB RAM / 512GB SSD / RTX 4060', 
        39990000, 
        1
    ),
    (
        (SELECT OrderId FROM dbo.Orders WHERE OrderCode = 'TS-20261114-0001'), 
        (SELECT VariantId FROM dbo.ProductVariants WHERE Sku = 'LOGI-GPX2-BLK'), 
        N'Chuột Gaming Không Dây Logitech G Pro X Superlight 2', 
        N'Đen (Black) - HERO 2 32K DPI / Lightspeed 2K', 
        3490000, 
        1
    );
END
GO
