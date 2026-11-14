# CLAUDE.md - TechStore Project Rules & Architecture

## 1. Tổng quan Dự án
- **Tên dự án:** TechStore - Website Thương mại Điện tử Thiết bị Công nghệ
- **Tech Stack:** C# (.NET 8.0), ASP.NET Core MVC, Entity Framework Core (Database-First), SQL Server, Bootstrap 5.
- **Tài liệu ngữ cảnh:** Luôn đọc `docs/PRD.md` để nắm nghiệp vụ và kiểm tra `docs/DB_SCHEMA.sql` cùng `Data/` trước khi viết bất kỳ truy vấn dữ liệu nào.

## 2. Cấu trúc Thư mục Chuẩn
- `docs/`: Chứa `PRD.md` (yêu cầu tính năng), `DB_SCHEMA.sql` (cấu trúc bảng SQL), `CHANGELOG.md` (tiến độ).
- `Areas/Admin/`: Phân hệ Quản trị viên (tách biệt hoàn toàn Controller và Views).
- `Controllers/`: Phân hệ Khách hàng (`Home`, `Product`, `Cart`, `Account`).
- `Models/` & `Data/`: Các Entity và `DbContext` được sinh tự động từ SQL Server (KHÔNG tự ý sửa tay nếu chưa cập nhật Database).
- `ViewModels/`: Các class chứa dữ liệu hiển thị ra Razor View.
- `Services/`: Nơi xử lý toàn bộ nghiệp vụ lõi (tính tiền, giỏ hàng, thanh toán, truy vấn phức tạp).

## 3. Quy tắc Code Bắt buộc (Strict Rules)
1. **Ngôn ngữ:** Giao tiếp với tôi, viết comment trong code và thông báo UI hoàn toàn bằng **Tiếng Việt có dấu**. Tên class, biến, hàm đặt bằng tiếng Anh chuẩn PascalCase/camelCase.
2. **Thin Controllers (Controller mỏng):** Không nhét logic nghiệp vụ dài hoặc truy vấn EF Core phức tạp trực tiếp trong Controller. Bắt buộc tách ra các lớp trong `Services/` và đăng ký Dependency Injection trong `Program.cs`.
3. **Bắt buộc dùng ViewModels:** Không truyền trực tiếp Entity Model của Database ra Razor View nếu View cần kết hợp dữ liệu từ nhiều bảng; luôn tạo class tương ứng trong `ViewModels/`.
4. **Chuẩn Entity Framework Core:**
   - Luôn dùng `async/await` (`ToListAsync()`, `FirstOrDefaultAsync()`, `SaveChangesAsync()`).
   - Dùng `.AsNoTracking()` cho các truy vấn chỉ đọc danh sách/chi tiết sản phẩm.
   - Dùng `BeginTransactionAsync()` khi xử lý đặt hàng (`Checkout`) để đảm bảo tạo đơn (`Orders`) và trừ kho (`StockQuantity`) diễn ra đồng bộ.
5. **Bảo mật & Giao diện:**
   - Gắn `[ValidateAntiForgeryToken]` cho mọi action `[HttpPost]`.
   - Không hardcode chuỗi kết nối Database hay mật khẩu trong code; luôn đọc từ `appsettings.json`.
   - Giao diện dùng Bootstrap 5, kết hợp Fetch API / AJAX cho các thao tác mượt mà (chọn biến thể nhảy giá, thêm giỏ hàng không load lại trang).

## 4. Quy tắc Hành động cho AI Agent (Antigravity)
- **Phạm vi chỉnh sửa:** Chỉ tạo hoặc sửa các file liên quan trực tiếp đến tính năng đang được yêu cầu. Tuyệt đối không tự ý viết lại (refactor) các tính năng cũ đang chạy ổn định.
- **Kiểm tra sau khi code:** Sau mỗi lần tạo hoặc sửa code C#, hãy chủ động chạy lệnh `dotnet build` trong Terminal để đảm bảo không có lỗi biên dịch