using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Services;

namespace TechStore.Controllers;

[Authorize]
public class OrderController : Controller
{
    private readonly IOrderService _orderService;
    private readonly ILogger<OrderController> _logger;

    public OrderController(IOrderService orderService, ILogger<OrderController> logger)
    {
        _orderService = orderService;
        _logger = logger;
    }

    [HttpGet]
    public async Task<IActionResult> Success(int id)
    {
        int? userId = null;
        if (!User.IsInRole("Admin"))
        {
            var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (int.TryParse(userIdStr, out var parsedId))
            {
                userId = parsedId;
            }
        }

        var orderVM = await _orderService.GetOrderSuccessVMAsync(id, userId);
        if (orderVM == null)
        {
            TempData["ErrorMessage"] = "Không tìm thấy thông tin đơn hàng yêu cầu.";
            return RedirectToAction(nameof(MyOrders));
        }

        return View(orderVM);
    }

    [HttpGet]
    public async Task<IActionResult> MyOrders()
    {
        var userIdStr = User.FindFirstValue(ClaimTypes.NameIdentifier);
        if (!int.TryParse(userIdStr, out var userId))
        {
            return RedirectToAction("Login", "Account");
        }

        var orders = await _orderService.GetUserOrdersAsync(userId);
        return View(orders);
    }
}
