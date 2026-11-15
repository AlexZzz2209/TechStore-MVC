using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TechStore.Areas.Admin.ViewModels;
using TechStore.Services;

namespace TechStore.Areas.Admin.Controllers;

[Area("Admin")]
[Authorize(Roles = "Admin")]
public class ProductAdminController : Controller
{
    private readonly IAdminService _adminService;
    private readonly IWebHostEnvironment _env;

    public ProductAdminController(IAdminService adminService, IWebHostEnvironment env)
    {
        _adminService = adminService;
        _env = env;
    }

    public async Task<IActionResult> Index(string? search, int? categoryId)
    {
        var vm = await _adminService.GetProductListAsync(search, categoryId);
        return View(vm);
    }

    public async Task<IActionResult> Create()
    {
        var vm = await _adminService.GetProductFormAsync(null);
        return View("Form", vm);
    }

    public async Task<IActionResult> Edit(int id)
    {
        var vm = await _adminService.GetProductFormAsync(id);
        return View("Form", vm);
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Save(ProductAdminFormVM model)
    {
        // Remove navigation properties from validation
        ModelState.Remove("Categories");
        ModelState.Remove("Brands");

        if (!ModelState.IsValid)
        {
            var refreshed = await _adminService.GetProductFormAsync(model.ProductId == 0 ? null : model.ProductId);
            model.Categories = refreshed.Categories;
            model.Brands = refreshed.Brands;
            return View("Form", model);
        }

        var (success, message, productId) = await _adminService.SaveProductAsync(model, _env.WebRootPath);
        if (success)
        {
            TempData["SuccessMessage"] = message;
            return RedirectToAction("Index");
        }

        TempData["ErrorMessage"] = message;
        var vm = await _adminService.GetProductFormAsync(model.ProductId == 0 ? null : model.ProductId);
        model.Categories = vm.Categories;
        model.Brands = vm.Brands;
        return View("Form", model);
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Delete(int id)
    {
        var (success, message) = await _adminService.DeleteProductAsync(id);
        TempData[success ? "SuccessMessage" : "ErrorMessage"] = message;
        return RedirectToAction("Index");
    }
}
