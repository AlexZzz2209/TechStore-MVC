using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Services;

namespace TechStore.Areas.Admin.Controllers;

[Area("Admin")]
[Authorize(Roles = "Admin")]
public class OrderAdminController : Controller
{
    private readonly IAdminService _adminService;

    public OrderAdminController(IAdminService adminService) => _adminService = adminService;

    public async Task<IActionResult> Index(string? status)
    {
        var vm = await _adminService.GetOrderListAsync(status);
        return View(vm);
    }

    public async Task<IActionResult> Detail(int id)
    {
        var vm = await _adminService.GetOrderDetailAsync(id);
        if (vm == null) return NotFound();
        return View(vm);
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> UpdateStatus(int orderId, string newStatus)
    {
        var (success, message) = await _adminService.UpdateOrderStatusAsync(orderId, newStatus);
        TempData[success ? "SuccessMessage" : "ErrorMessage"] = message;
        return RedirectToAction("Detail", new { id = orderId });
    }
}
