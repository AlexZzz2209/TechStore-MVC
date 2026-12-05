-- ============================================================================
-- Cập nhật đường dẫn ảnh chụp sản phẩm thật cho TechStoreDB
-- ============================================================================
USE TechStoreDB;
GO

UPDATE Products SET MainImageUrl = N'/images/products/asus-rog-strix-g16.jpg'       WHERE ProductId = 1;
UPDATE Products SET MainImageUrl = N'/images/products/msi-katana-15.webp'            WHERE ProductId = 2;
UPDATE Products SET MainImageUrl = N'/images/products/logitech-gpx2.png'             WHERE ProductId = 3;
UPDATE Products SET MainImageUrl = N'/images/products/asus-rog-gladius3.png'         WHERE ProductId = 4;
UPDATE Products SET MainImageUrl = N'/images/products/macbook-pro-14.png'            WHERE ProductId = 5;
UPDATE Products SET MainImageUrl = N'/images/products/iphone-16-pro-max.png'         WHERE ProductId = 6;
UPDATE Products SET MainImageUrl = N'/images/products/samsung-galaxy-s24-ultra.png'  WHERE ProductId = 7;
UPDATE Products SET MainImageUrl = N'/images/products/keychron-q1-pro.webp'          WHERE ProductId = 8;
UPDATE Products SET MainImageUrl = N'/images/products/asus-rog-azoth.webp'           WHERE ProductId = 9;
UPDATE Products SET MainImageUrl = N'/images/products/apple-airpods-max.png'         WHERE ProductId = 10;

-- Đồng bộ ImageUrl của các biến thể (ProductVariants) sang ảnh thật tương ứng
UPDATE ProductVariants SET ImageUrl = N'/images/products/asus-rog-strix-g16.jpg'      WHERE ProductId = 1;
UPDATE ProductVariants SET ImageUrl = N'/images/products/msi-katana-15.webp'           WHERE ProductId = 2;
UPDATE ProductVariants SET ImageUrl = N'/images/products/logitech-gpx2.png'            WHERE ProductId = 3;
UPDATE ProductVariants SET ImageUrl = N'/images/products/asus-rog-gladius3.png'        WHERE ProductId = 4;
UPDATE ProductVariants SET ImageUrl = N'/images/products/macbook-pro-14.png'           WHERE ProductId = 5;
UPDATE ProductVariants SET ImageUrl = N'/images/products/iphone-16-pro-max.png'        WHERE ProductId = 6;
UPDATE ProductVariants SET ImageUrl = N'/images/products/samsung-galaxy-s24-ultra.png' WHERE ProductId = 7;
UPDATE ProductVariants SET ImageUrl = N'/images/products/keychron-q1-pro.webp'         WHERE ProductId = 8;
UPDATE ProductVariants SET ImageUrl = N'/images/products/asus-rog-azoth.webp'          WHERE ProductId = 9;
UPDATE ProductVariants SET ImageUrl = N'/images/products/apple-airpods-max.png'        WHERE ProductId = 10;
GO
