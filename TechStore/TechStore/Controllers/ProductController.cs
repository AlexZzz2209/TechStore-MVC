using Microsoft.AspNetCore.Mvc;
using TechStore.Services;
using TechStore.ViewModels;

namespace TechStore.Controllers;

public class ProductController : Controller
{
    private readonly IProductService _productService;
    private readonly ILogger<ProductController> _logger;

    public ProductController(IProductService productService, ILogger<ProductController> logger)
    {
        _productService = productService;
        _logger = logger;
    }

    [HttpGet]
    public async Task<IActionResult> Index([FromQuery] ProductFilterVM filter)
    {
        var model = await _productService.GetProductListAsync(filter);
        return View(model);
    }

    [HttpGet]
    public async Task<IActionResult> Detail(string slug)
    {
        if (string.IsNullOrWhiteSpace(slug))
        {
            return RedirectToAction(nameof(Index));
        }

        var model = await _productService.GetProductDetailBySlugAsync(slug);
        if (model == null)
        {
            return NotFound();
        }

        return View(model);
    }
}
