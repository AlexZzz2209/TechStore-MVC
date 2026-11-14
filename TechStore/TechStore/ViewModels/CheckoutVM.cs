using System.ComponentModel.DataAnnotations;

namespace TechStore.ViewModels;

public class CheckoutVM
{
    [Required(ErrorMessage = "Vui lòng nhập họ và tên người nhận")]
    [Display(Name = "Họ và tên")]
    [StringLength(100, ErrorMessage = "Họ tên không được vượt quá 100 ký tự")]
    public string CustomerName { get; set; } = string.Empty;

    [Required(ErrorMessage = "Vui lòng nhập địa chỉ email")]
    [EmailAddress(ErrorMessage = "Địa chỉ email không đúng định dạng")]
    [Display(Name = "Email")]
    [StringLength(150, ErrorMessage = "Email không được vượt quá 150 ký tự")]
    public string CustomerEmail { get; set; } = string.Empty;

    [Required(ErrorMessage = "Vui lòng nhập số điện thoại người nhận")]
    [RegularExpression(@"^0\d{9}$", ErrorMessage = "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng số 0 (ví dụ: 0912345678)")]
    [Display(Name = "Số điện thoại")]
    public string CustomerPhone { get; set; } = string.Empty;

    [Required(ErrorMessage = "Vui lòng nhập địa chỉ nhận hàng")]
    [Display(Name = "Địa chỉ giao hàng")]
    [StringLength(255, ErrorMessage = "Địa chỉ không được vượt quá 255 ký tự")]
    public string ShippingAddress { get; set; } = string.Empty;

    [Display(Name = "Ghi chú đơn hàng")]
    [StringLength(500, ErrorMessage = "Ghi chú không được vượt quá 500 ký tự")]
    public string? Note { get; set; }

    [Required(ErrorMessage = "Vui lòng chọn phương thức thanh toán")]
    [Display(Name = "Phương thức thanh toán")]
    public string PaymentMethod { get; set; } = "COD"; // "COD" hoặc "VietQR"

    // Danh sách mặt hàng trong giỏ để hiển thị tóm tắt tại trang Checkout
    public List<CartItemVM> CartItems { get; set; } = new();

    // Tổng tiền thanh toán
    public decimal TotalAmount => CartItems.Sum(i => i.SubTotal);

    // Tổng số lượng sản phẩm
    public int TotalQuantity => CartItems.Sum(i => i.Quantity);
}
