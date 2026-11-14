using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Services;
using TechStore.ViewModels;

namespace TechStore.Controllers;

public class CartController : Controller
{
    private readonly ICartService _cartService;
    private readonly IOrderService _orderService;
    private readonly IAccountService _accountService;
    private readonly ILogger<CartController> _logger;

    public CartController(
        ICartService cartService,
        IOrderService orderService,
        IAccountService accountService,
        ILogger<CartController> logger)
    {
        _cartService = cartService;
        _orderService = orderService;
        _accountService = accountService;
        _logger = logger;
    }

    [HttpGet]
    public IActionResult Index()
    {
        var cart = _cartService.GetCart();
        return View(cart);
    }

    [HttpGet]
    public IActionResult Count()
    {
        var count = _cartService.GetCartCount();
        return Json(new { count });
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Add(int variantId, int quantity = 1)
    {
        var (success, message, totalCount) = await _cartService.AddToCartAsync(variantId, quantity);

        if (IsAjaxRequest())
        {
            return Json(new
            {
                success,
                message,
                totalCount
            });
        }

        if (success)
        {
            TempData["SuccessMessage"] = message;
        }
        else
        {
            TempData["ErrorMessage"] = message;
        }

        return RedirectBack();
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Update(int variantId, int quantity)
    {
        var result = await _cartService.UpdateQuantityAsync(variantId, quantity);

        if (IsAjaxRequest())
        {
            return Json(new
            {
                success = result.Success,
                message = result.Message,
                newQuantity = result.NewQuantity,
                itemSubTotal = result.ItemSubTotal,
                cartTotal = result.CartTotal,
                cartCount = result.CartCount
            });
        }

        if (result.Success)
        {
            TempData["SuccessMessage"] = result.Message;
        }
        else
        {
            TempData["ErrorMessage"] = result.Message;
        }

        return RedirectToAction(nameof(Index));
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult Remove(int variantId)
    {
        var result = _cartService.RemoveItem(variantId);

        if (IsAjaxRequest())
        {
            return Json(new
            {
                success = result.Success,
                message = result.Message,
                cartTotal = result.CartTotal,
                cartCount = result.CartCount
            });
        }

        if (result.Success)
        {
            TempData["SuccessMessage"] = result.Message;
        }
        else
        {
            TempData["ErrorMessage"] = result.Message;
        }

        return RedirectToAction(nameof(Index));
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult Clear()
    {
        _cartService.ClearCart();
        TempData["SuccessMessage"] = "Đã làm trống toàn bộ giỏ hàng.";
        return RedirectToAction(nameof(Index));
    }

    [Authorize]
    [HttpGet]
    public async Task<IActionResult> Checkout()
    {
        var cart = _cartService.GetCart();
        if (!cart.Any())
        {
            TempData["WarningMessage"] = "Giỏ hàng của bạn đang trống. Vui lòng chọn sản phẩm trước khi thanh toán.";
            return RedirectToAction(nameof(Index));
        }

        var model = new CheckoutVM
        {
            CartItems = cart,
            PaymentMethod = "COD"
        };

        // Điền trước thông tin từ tài khoản đang đăng nhập
        var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (int.TryParse(userIdStr, out var userId))
        {
            var user = await _accountService.GetUserByIdAsync(userId);
            if (user != null)
            {
                model.CustomerName = user.FullName;
                model.CustomerEmail = user.Email;
                model.CustomerPhone = user.PhoneNumber ?? string.Empty;
                model.ShippingAddress = user.Address ?? string.Empty;
            }
        }

        return View(model);
    }

    [Authorize]
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Checkout(CheckoutVM model)
    {
        var cart = _cartService.GetCart();
        if (!cart.Any())
        {
            TempData["WarningMessage"] = "Giỏ hàng của bạn đang trống. Vui lòng chọn sản phẩm trước khi thanh toán.";
            return RedirectToAction(nameof(Index));
        }

        if (!ModelState.IsValid)
        {
            model.CartItems = cart;
            return View(model);
        }

        int? userId = null;
        var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (int.TryParse(userIdStr, out var parsedUserId))
        {
            userId = parsedUserId;
        }

        var (success, errorMessage, order) = await _orderService.CreateOrderAsync(userId, model, cart);

        if (!success || order == null)
        {
            ModelState.AddModelError(string.Empty, errorMessage ?? "Không thể hoàn tất tạo đơn hàng. Vui lòng thử lại.");
            model.CartItems = cart;
            return View(model);
        }

        // Xóa giỏ hàng sau khi đặt thành công
        _cartService.ClearCart();

        TempData["SuccessMessage"] = $"Đặt hàng thành công! Mã đơn hàng: #{order.OrderCode}";
        return RedirectToAction("Success", "Order", new { id = order.OrderId });
    }

    private bool IsAjaxRequest()
    {
        return Request.Headers["X-Requested-With"] == "XMLHttpRequest" ||
               (Request.Headers.Accept.ToString().Contains("application/json"));
    }

    private IActionResult RedirectBack()
    {
        var referer = Request.Headers.Referer.ToString();
        if (!string.IsNullOrWhiteSpace(referer) && Url.IsLocalUrl(referer))
        {
            return Redirect(referer);
        }
        return RedirectToAction("Index", "Home");
    }
}
