-- ============================================================================
-- SCRIPT TẠO BẢNG ProductImages (LƯU NHIỀU ẢNH GÓC ĐỘ CHO SẢN PHẨM)
-- An toàn với dữ liệu hiện có (chỉ tạo mới nếu bảng chưa tồn tại)
-- ============================================================================

USE TechStoreDB;
GO

IF OBJECT_ID(N'dbo.ProductImages', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProductImages (
        ImageId INT IDENTITY(1,1) NOT NULL,
        ProductId INT NOT NULL,
        ImageUrl NVARCHAR(255) NOT NULL,
        DisplayOrder INT NOT NULL CONSTRAINT DF_ProductImages_DisplayOrder DEFAULT (0),

        CONSTRAINT PK_ProductImages PRIMARY KEY CLUSTERED (ImageId ASC),
        CONSTRAINT FK_ProductImages_Products FOREIGN KEY (ProductId)
            REFERENCES dbo.Products (ProductId) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX IX_ProductImages_ProductId
        ON dbo.ProductImages (ProductId ASC);

    PRINT N'Đã tạo bảng dbo.ProductImages thành công!';
END
ELSE
BEGIN
    PRINT N'Bảng dbo.ProductImages đã tồn tại, bỏ qua bước tạo mới.';
END
GO
