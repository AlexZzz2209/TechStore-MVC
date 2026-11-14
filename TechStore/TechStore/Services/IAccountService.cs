using TechStore.Models;
using TechStore.ViewModels;

namespace TechStore.Services;

public interface IAccountService
{
    Task<(bool Success, string? ErrorMessage, User? User)> RegisterAsync(RegisterVM model);
    Task<(bool Success, string? ErrorMessage, User? User)> LoginAsync(LoginVM model);
    Task<User?> GetUserByIdAsync(int userId);
    Task<List<UserOrderVM>> GetOrderHistoryAsync(int userId);
}
