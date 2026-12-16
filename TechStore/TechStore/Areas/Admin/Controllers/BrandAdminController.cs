using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Areas.Admin.ViewModels;
using TechStore.Services;

namespace TechStore.Areas.Admin.Controllers;

[Area("Admin")]
[Authorize(Roles = "Admin")]
public class BrandAdminController : Controller
{
    private readonly IAdminService _adminService;//gọi tới AdminService.cs để xử lý cơ sở dữ liệu.
    private readonly IWebHostEnvironment _env;

    public BrandAdminController(IAdminService adminService, IWebHostEnvironment env)
    {
        _adminService = adminService;
        _env = env;
    }

    // GET: /Admin/BrandAdmin
    public async Task<IActionResult> Index(string? search)
    {
        var vm = await _adminService.GetBrandListAsync(search);
        return View(vm);
    }

    // GET: /Admin/BrandAdmin/Create
    public IActionResult Create()
    {
        return View(new BrandAdminFormVM());
    }

    // POST: /Admin/BrandAdmin/Create
    [HttpPost]
    [ValidateAntiForgeryToken]//kiểm tra token chống giả mạo
    public async Task<IActionResult> Create(BrandAdminFormVM model)
    {
        ModelState.Remove("LogoFile");

        if (!ModelState.IsValid)
            return View(model);

        model.BrandId = 0;
        var (success, message) = await _adminService.SaveBrandAsync(model, _env.WebRootPath);
        if (success)
        {
            TempData["SuccessMessage"] = message;
            return RedirectToAction(nameof(Index));
        }

        TempData["ErrorMessage"] = message;
        return View(model);
    }

    // GET: /Admin/BrandAdmin/Edit/5
    public async Task<IActionResult> Edit(int id)
    {
        var vm = await _adminService.GetBrandFormAsync(id);
        if (vm == null)
        {
            TempData["ErrorMessage"] = "Không tìm thấy thương hiệu.";
            return RedirectToAction(nameof(Index));
        }

        return View(vm);
    }

    // POST: /Admin/BrandAdmin/Edit/5
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Edit(int id, BrandAdminFormVM model)
    {
        ModelState.Remove("LogoFile");

        if (id != model.BrandId)
        {
            TempData["Error"] = "Dữ liệu thương hiệu không hợp lệ.";
            return RedirectToAction(nameof(Index));
        }

        if (!ModelState.IsValid)
            return View(model);

        var (success, message) = await _adminService.SaveBrandAsync(model, _env.WebRootPath);
        if (success)
        {
            TempData["SuccessMessage"] = message;
            return RedirectToAction(nameof(Index));
        }

        TempData["ErrorMessage"] = message;
        return View(model);
    }

    // POST: /Admin/BrandAdmin/Delete
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Delete(int id)
    {
        var (success, message) = await _adminService.DeleteBrandAsync(id);
        TempData[success ? "SuccessMessage" : "ErrorMessage"] = message;
        return RedirectToAction(nameof(Index));
    }
}
