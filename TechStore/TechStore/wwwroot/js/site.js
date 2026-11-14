// TechStore Client-Side Scripts

document.addEventListener('DOMContentLoaded', function () {
    // 1. Tự động tải số lượng mặt hàng trong giỏ hàng
    updateCartCountBadge();
});

function updateCartCountBadge() {
    fetch('/Cart/Count')
        .then(response => {
            if (response.ok) return response.json();
            return null;
        })
        .then(data => {
            if (data && typeof data.count !== 'undefined') {
                const badge = document.getElementById('cartCountBadge');
                if (badge) {
                    badge.textContent = data.count;
                }
            }
        })
        .catch(err => console.debug('Không thể tải số lượng giỏ hàng:', err));
}
