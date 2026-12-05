using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Areas.Admin.ViewModels;
using TechStore.Services;

namespace TechStore.Areas.Admin.Controllers;

[Area("Admin")]
[Authorize(Roles = "Admin")]
public class CategoryAdminController : Controller
{
    private readonly IAdminService _adminService;
    private readonly IWebHostEnvironment _env;

    public CategoryAdminController(IAdminService adminService, IWebHostEnvironment env)
    {
        _adminService = adminService;
        _env = env;
    }

    // GET: /Admin/CategoryAdmin
    public async Task<IActionResult> Index(string? search)
    {
        var vm = await _adminService.GetCategoryListAsync(search);
        return View(vm);
    }

    // GET: /Admin/CategoryAdmin/Create
    public IActionResult Create()
    {
        return View("Form", new CategoryAdminFormVM());
    }

    // GET: /Admin/CategoryAdmin/Edit/5
    public async Task<IActionResult> Edit(int id)
    {
        var vm = await _adminService.GetCategoryFormAsync(id);
        if (vm == null)
        {
            TempData["ErrorMessage"] = "Không tìm thấy danh mục.";
            return RedirectToAction("Index");
        }
        return View("Form", vm);
    }

    // POST: /Admin/CategoryAdmin/Save
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Save(CategoryAdminFormVM model)
    {
        // Loại bỏ ImageFile khỏi validation vì là optional
        ModelState.Remove("ImageFile");

        if (!ModelState.IsValid)
            return View("Form", model);

        var (success, message) = await _adminService.SaveCategoryAsync(model, _env.WebRootPath);
        if (success)
        {
            TempData["SuccessMessage"] = message;
            return RedirectToAction("Index");
        }

        TempData["ErrorMessage"] = message;
        return View("Form", model);
    }

    // POST: /Admin/CategoryAdmin/Delete
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Delete(int id)
    {
        var (success, message) = await _adminService.DeleteCategoryAsync(id);
        TempData[success ? "SuccessMessage" : "ErrorMessage"] = message;
        return RedirectToAction("Index");
    }
}
