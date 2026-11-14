# PRD - TÀI LIỆU YÊU CẦU SẢN PHẨM (PRODUCT REQUIREMENTS DOCUMENT)
## DỰ ÁN: TECHSTORE - WEBSITE THƯƠNG MẠI ĐIỆN TỬ THIẾT BỊ CÔNG NGHỆ

---

## 1. TỔNG QUAN DỰ ÁN
- **Tên dự án:** TechStore
- **Mục tiêu:** Xây dựng website thương mại điện tử chuyên cung cấp thiết bị công nghệ (Laptop, Phụ kiện Gaming, Chuột, Bàn phím...) với trải nghiệm mua sắm hiện đại, tốc độ cao, hỗ trợ đa cấu hình sản phẩm và tích hợp thanh toán tiện lợi (COD & VietQR).
- **Công nghệ áp dụng:**
  - **Backend:** C# (.NET 8.0), ASP.NET Core MVC.
  - **ORM / Database:** Entity Framework Core (Database-First), Microsoft SQL Server.
  - **Frontend:** Razor Views, Bootstrap 5, Vanilla JS / Fetch API cho các tính năng tương tác không tải lại trang.
  - **Thanh toán:** COD (Cash on Delivery) và VietQR (Mã QR thanh toán chuyển khoản ngân hàng chuẩn Napas).

---

## 2. ĐỐI TƯỢNG NGƯỜI DÙNG & PHÂN QUYỀN
Hệ thống phân chia 2 nhóm vai trò chính:
1. **Khách hàng (Guest / Customer):**
   - **Khách vãng lai (Guest):** Xem sản phẩm, tìm kiếm, lọc, chọn biến thể, thêm vào giỏ hàng Session, thanh toán đơn hàng không bắt buộc đăng nhập.
   - **Khách đã có tài khoản (Customer):** Đăng nhập, quản lý thông tin cá nhân, xem lịch sử đơn hàng và trạng thái đơn hàng.
2. **Quản trị viên (Admin):**
   - Đăng nhập vào phân hệ quản trị `Areas/Admin`.
   - Toàn quyền quản lý danh mục, thương hiệu, sản phẩm, biến thể, thông số kỹ thuật, đơn hàng và khách hàng.

---

## 3. CÁC TÍNH NĂNG CHI TIẾT - PHÂN HỆ KHÁCH HÀNG

### 3.1. Trang chủ (Home)
- **Banner & Khuyến mãi:** Trình chiếu slider các chiến dịch ưu đãi, sản phẩm công nghệ hot.
- **Danh mục nổi bật:** Danh sách nhanh các danh mục thiết bị chính (Laptop, Chuột Gaming...).
- **Sản phẩm mới & Nổi bật:** Hiển thị dạng lưới thẻ sản phẩm (Card) gồm ảnh, tên, giá khởi điểm từ biến thể thấp nhất, nhãn giảm giá (nếu có).

### 3.2. Danh sách sản phẩm & Bộ lọc (Product Catalog & Filter)
- **Tìm kiếm:** Tìm theo từ khóa tên sản phẩm.
- **Bộ lọc đa tiêu chí (Filter):**
  - Lọc theo Danh mục (`CategoryId`).
  - Lọc theo Thương hiệu (`BrandId`).
  - Lọc theo Khoảng giá (Dưới 1 triệu, 1 - 5 triệu, 5 - 20 triệu, Trên 20 triệu hoặc slider tùy chỉnh).
- **Sắp xếp:** Mới nhất, Giá tăng dần, Giá giảm dần, Bán chạy nhất.
- **Phân trang (Pagination):** Hiển thị danh sách sản phẩm mượt mà, thân thiện SEO.

### 3.3. Chi tiết sản phẩm & Biến thể nhảy giá (Product Detail & Dynamic Variants)
- **Hình ảnh sản phẩm:** Gallery ảnh chính và ảnh tương ứng theo biến thể màu sắc.
- **Chọn biến thể nhảy giá động (AJAX / Fetch API):**
  - Khách hàng chọn cấu hình (CPU/RAM/SSD) hoặc màu sắc.
  - JavaScript gửi request lấy thông tin hoặc cập nhật ngay lập tức: **Giá tiền (`Price`)**, **Giá gốc (`OriginalPrice`)**, **Số lượng tồn kho (`StockQuantity`)**, **Mã SKU**, và **Ảnh đại diện biến thể** mà không cần reload trang.
  - Nếu hết hàng (`StockQuantity == 0`), hiển thị trạng thái "Hết hàng" và vô hiệu hóa nút "Thêm vào giỏ".
- **Thông số kỹ thuật chi tiết (Product Specs):**
  - Hiển thị bảng cấu hình rõ ràng phân theo nhóm (`SpecGroup`: Vi xử lý, Màn hình, Card đồ họa, Cảm biến, Pin, Cân nặng...).
- **Mô tả chi tiết:** Hỗ trợ bài viết đánh giá, hướng dẫn sử dụng.

### 3.4. Giỏ hàng lưu Session (Session-based Cart)
- **Lưu trữ Session:** Giỏ hàng được lưu trong ASP.NET Core Session (`ISession`) dạng JSON, bảo đảm khách chưa đăng nhập vẫn thêm hàng bình thường.
- **Thao tác giỏ hàng:**
  - Thêm biến thể sản phẩm vào giỏ (thông báo Toast/Popup không load lại trang qua AJAX).
  - Cập nhật số lượng (kiểm tra tồn kho không vượt quá `StockQuantity`).
  - Xóa từng mặt hàng hoặc làm trống toàn bộ giỏ.
  - Tự động tính tổng tiền giỏ hàng, phí vận chuyển tạm tính.

### 3.5. Quy trình Đặt hàng & Thanh toán (Checkout)
- **Thông tin nhận hàng:** Họ tên, số điện thoại, email, địa chỉ giao hàng, ghi chú đơn hàng.
- **Hình thức thanh toán:**
  1. **COD (Thanh toán khi nhận hàng):** Tạo đơn hàng với trạng thái thanh toán `Pending`, xác nhận qua email/hệ thống.
  2. **VietQR (Chuyển khoản qua ngân hàng):**
     - Tạo mã đơn hàng duy nhất (ví dụ: `TS-20261114-XXXX`).
     - Tự động sinh link ảnh VietQR chuẩn Napas (dựa trên API VietQR: Ngân hàng thụ hưởng, STK, Số tiền chính xác, Nội dung chuyển khoản là mã đơn hàng).
     - Khách hàng quét mã bằng ứng dụng ngân hàng và hoàn tất đặt hàng.
- **Xử lý Transaction an toàn:**
  - Sử dụng `BeginTransactionAsync()` trong EF Core.
  - Kiểm tra tồn kho của từng biến thể (`StockQuantity >= Quantity`).
  - Trừ kho ngay khi tạo đơn thành công.
  - Làm trống giỏ hàng sau khi đơn hàng được lưu.

### 3.6. Tra cứu & Quản lý đơn hàng (Order Tracking)
- Khách hàng xem lại trang chi tiết đơn hàng ngay sau khi thanh toán thành công (kèm hướng dẫn chuyển khoản nếu chọn VietQR).
- Cho phép tra cứu đơn qua Mã đơn hàng + Số điện thoại.
- Khách có tài khoản có thể xem toàn bộ lịch sử đơn hàng và tiến trình xử lý (Chờ xử lý -> Đã xác nhận -> Đang giao -> Hoàn tất -> Đã hủy).

---

## 4. CÁC TÍNH NĂNG CHI TIẾT - PHÂN HỆ QUẢN TRỊ (Areas/Admin)

### 4.1. Bảng điều khiển (Dashboard)
- Thống kê tổng doanh thu theo ngày/tháng/năm.
- Số lượng đơn hàng mới, đơn chờ xác nhận.
- Cảnh báo sản phẩm/biến thể sắp hết hàng (`StockQuantity < 5`).
- Biểu đồ đơn hàng và danh sách đơn mới nhất.

### 4.2. Quản lý Danh mục (Categories) & Thương hiệu (Brands)
- Xem danh sách, tạo mới, chỉnh sửa, ẩn/hiện, xóa danh mục và thương hiệu.
- Tự động sinh `Slug` thân thiện URL.

### 4.3. Quản lý Sản phẩm (Products) & Biến thể (Variants)
- **Sản phẩm:**
  - Thêm/sửa sản phẩm: Tên, slug, danh mục, thương hiệu, mô tả ngắn, mô tả chi tiết, ảnh chính.
  - Đánh dấu sản phẩm nổi bật (`IsFeatured`).
- **Biến thể sản phẩm (`ProductVariants`):**
  - Quản lý nhiều phiên bản cho một sản phẩm: Mã SKU, màu sắc, cấu hình, giá bán, giá gốc, số lượng kho, ảnh riêng từng biến thể.
  - Cập nhật nhanh số lượng tồn kho.
- **Thông số kỹ thuật (`ProductSpecs`):**
  - Thêm, sửa, xóa các thông số cấu hình chi tiết theo nhóm (CPU, RAM, Màn hình, Khối lượng...).

### 4.4. Quản lý Đơn hàng (Orders)
- Xem danh sách đơn hàng lọc theo trạng thái (`Pending`, `Confirmed`, `Shipping`, `Completed`, `Cancelled`).
- Xem chi tiết từng đơn hàng: Danh sách mặt hàng (snapshot tên sản phẩm, biến thể, giá tại thời điểm mua), thông tin giao hàng.
- Cập nhật trạng thái đơn hàng và trạng thái thanh toán (`Pending`, `Paid`, `Failed`).

### 4.5. Quản lý Tài khoản (Users)
- Danh sách tài khoản khách hàng và nhân viên/quản trị viên.
- Khóa / Kích hoạt tài khoản (`IsActive`).

---

## 5. YÊU CẦU PHI CHỨC NĂNG & QUY CHUẨN KỸ THUẬT
1. **Toàn vẹn dữ liệu (Data Integrity):**
   - Đầy đủ ràng buộc khóa ngoại `FOREIGN KEY`, `UNIQUE` cho SKU, Slug, Email, OrderCode.
   - Sử dụng ràng buộc `CHECK (Price >= 0)`, `CHECK (StockQuantity >= 0)`.
2. **Hiệu năng & Trải nghiệm (Performance & UX):**
   - Chọn biến thể nhảy giá mượt mà bằng Fetch API không giật trang.
   - Thêm giỏ hàng tương tác nhanh bằng AJAX notification.
   - Truy vấn đọc danh sách/chi tiết luôn dùng `.AsNoTracking()`.
3. **Bảo mật:**
   - Mã hóa mật khẩu an toàn bằng thuật toán băm (BCrypt / PBKDF2 / SHA256 kèm Salt).
   - Kiểm tra Token chống giả mạo `[ValidateAntiForgeryToken]` cho mọi thao tác POST.
   - Đảm bảo quyền truy cập `[Authorize(Roles = "Admin")]` cho toàn bộ `Areas/Admin`.
