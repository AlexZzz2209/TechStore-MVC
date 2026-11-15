using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Services;

namespace TechStore.Areas.Admin.Controllers;

[Area("Admin")]
[Authorize(Roles = "Admin")]
public class DashboardController : Controller
{
    private readonly IAdminService _adminService;

    public DashboardController(IAdminService adminService) => _adminService = adminService;

    public async Task<IActionResult> Index()
    {
        var vm = await _adminService.GetDashboardAsync();
        return View(vm);
    }
}
