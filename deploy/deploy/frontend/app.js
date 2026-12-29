const state = {
  page: 1,
  meta: { page: 1, total: 0, totalPages: 0 },
  filters: {},
  token: localStorage.getItem('dcn_token'),
  user: null,
  cart: loadCart(),
};

const $ = (selector) => document.querySelector(selector);
const productGrid = $('#product-grid');
const dialogs = {
  auth: $('#auth-dialog'),
  detail: $('#detail-dialog'),
  cart: $('#cart-dialog'),
  checkout: $('#checkout-dialog'),
  orders: $('#orders-dialog'),
  orderDetail: $('#order-detail-dialog'),
};

function escapeHtml(value) {
  return String(value ?? '').replace(/[&<>"']/g, (character) => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;',
  }[character]));
}

function formatPrice(value) {
  return `${Number(value).toLocaleString('vi-VN')} ₫`;
}

function showToast(message, isError = false) {
  const toast = document.createElement('div');
  toast.className = `toast${isError ? ' error' : ''}`;
  toast.textContent = message;
  $('#toast-region').append(toast);
  window.setTimeout(() => toast.remove(), 3800);
}

async function api(path, options = {}) {
  const headers = new Headers(options.headers || {});
  if (options.body) headers.set('Content-Type', 'application/json');
  if (state.token) headers.set('Authorization', `Bearer ${state.token}`);

  const response = await fetch(path, { ...options, headers });
  const payload = await response.json().catch(() => null);
  if (!response.ok) {
    throw new Error(payload?.error?.message || `Yêu cầu thất bại (${response.status})`);
  }
  return payload;
}

function loadCart() {
  try {
    const stored = JSON.parse(localStorage.getItem('dcn_cart') || '[]');
    if (!Array.isArray(stored)) return [];
    return stored.filter((item) =>
      Number.isInteger(item.productId) &&
      typeof item.name === 'string' &&
      Number.isFinite(item.price) &&
      Number.isInteger(item.quantity) &&
      item.quantity > 0
    );
  } catch (error) {
    console.warn('Không thể đọc giỏ hàng đã lưu:', error);
    return [];
  }
}

function saveCart() {
  try {
    localStorage.setItem('dcn_cart', JSON.stringify(state.cart));
  } catch (error) {
    console.error('Không thể lưu giỏ hàng:', error);
    showToast('Không thể lưu giỏ hàng trên trình duyệt này.', true);
  }
  updateCartCount();
}

const productPhotos = Object.freeze({
  "1": "/images/iphone-15.jpeg",
  "2": "/images/galaxy-s24.jpeg",
  "3": "/images/xiaomi-14t.webp",
  "4": "/images/macbook-air-m2.webp",
  "5": "/images/dell-inspiron-3520.jpeg",
  "6": "/images/asus-vivobook-x1404.jpeg",
  "7": "/images/ipad-10.png",
  "8": "/images/galaxy-tab-s9-fe.jpeg",
  "9": "/images/airpods-pro-2.jpeg",
  "10": "/images/watch-se.jpeg",
  "11": "/images/jbl-tune-520bt.png",
  "12": "/images/mx-master-3s.png"
});
function thumbnail(item) {
  const src = productPhotos[Number(item.productId)];
  return src ? `<img class="thumb" src="${src}" alt="" width="46" height="46">` : '';
}

function productIcon(product) {
  const text = `${product.category} ${product.name}`.toLowerCase();
  if (text.includes('laptop') || text.includes('máy tính')) return '⌨';
  if (text.includes('tai nghe') || text.includes('headphone')) return '♫';
  if (text.includes('đồng hồ') || text.includes('watch')) return '◷';
  if (text.includes('tablet') || text.includes('ipad') || text.includes('máy tính bảng')) return '▤';
  if (text.includes('phụ kiện')) return '✧';
  return '▯';
}

function productVisual(product, extraClass = '') {
  const tone = Number(product.productId) % 4;
  const imageUrl = productPhotos[Number(product.productId)] || (typeof product.imageUrl === 'string' ? product.imageUrl.trim() : '');
  let safeImageUrl = '';
  if (imageUrl) {
    try {
      const parsedUrl = new URL(imageUrl, window.location.origin);
      if (parsedUrl.protocol === 'http:' || parsedUrl.protocol === 'https:') safeImageUrl = imageUrl;
    } catch (error) {
      console.warn('Đường dẫn ảnh sản phẩm không hợp lệ:', error);
    }
  }
  return `<div class="product-visual tone-${tone}${safeImageUrl ? ' has-image' : ''} ${extraClass}">
    <span class="product-category">${escapeHtml(product.category || 'Công nghệ')}</span>
    ${safeImageUrl ? `<img class="product-photo" src="${escapeHtml(safeImageUrl)}" alt="${escapeHtml(product.name)}" loading="lazy">` : ''}
    <span class="product-glyph" aria-hidden="true">${productIcon(product)}</span>
  </div>`;
}

function attachProductImageFallback(container) {
  container.querySelectorAll('.product-photo').forEach((image) => {
    image.addEventListener('error', () => {
      const visual = image.closest('.product-visual');
      if (visual) visual.classList.remove('has-image');
      image.remove();
    }, { once: true });
  });
}

function renderProducts(products) {
  if (!products.length) {
    productGrid.innerHTML = '<div class="empty-state"><strong>Chưa tìm thấy sản phẩm</strong><span>Thử thay đổi từ khóa hoặc bộ lọc của bạn.</span></div>';
    return;
  }

  productGrid.innerHTML = products.map((product) => `
    <article class="product-card">
      ${productVisual(product)}
      <div class="product-info">
        <p class="product-brand">${escapeHtml(product.brand || 'Thương hiệu')}</p>
        <h3 class="product-name">${escapeHtml(product.name)}</h3>
        <p class="product-price">${formatPrice(product.price)}</p>
        <div class="product-actions">
          <button type="button" data-action="add" data-id="${Number(product.productId)}" ${product.inStock ? '' : 'disabled'}>
            ${product.inStock ? 'Thêm vào giỏ' : 'Hết hàng'}
          </button>
          <button type="button" data-action="detail" data-id="${Number(product.productId)}" aria-label="Xem ${escapeHtml(product.name)}">↗</button>
        </div>
      </div>
    </article>
  `).join('');
  attachProductImageFallback(productGrid);
}

function renderPagination() {
  const container = $('#pagination');
  const { page, totalPages } = state.meta;
  if (totalPages <= 1) {
    container.innerHTML = '';
    return;
  }

  const firstPage = Math.max(1, Math.min(page - 2, totalPages - 4));
  const lastPage = Math.min(totalPages, firstPage + 4);
  const buttons = [];
  for (let number = firstPage; number <= lastPage; number += 1) {
    buttons.push(`<button type="button" data-page="${number}" ${number === page ? 'aria-current="page"' : ''}>${number}</button>`);
  }
  container.innerHTML = `<button type="button" data-page="${page - 1}" aria-label="Trang trước" ${page <= 1 ? 'disabled' : ''}>‹</button>
    ${buttons.join('')}
    <button type="button" data-page="${page + 1}" aria-label="Trang sau" ${page >= totalPages ? 'disabled' : ''}>›</button>`;
}

async function loadProducts(page = 1) {
  productGrid.innerHTML = '<div class="loading-state"><span class="spinner"></span> Đang tải sản phẩm...</div>';
  $('#pagination').innerHTML = '';
  const params = new URLSearchParams({ page: String(page), limit: '12' });
  Object.entries(state.filters).forEach(([key, value]) => {
    if (value !== '') params.set(key, value);
  });

  try {
    const result = await api(`/products?${params.toString()}`);
    state.meta = result.meta;
    state.page = result.meta.page;
    renderProducts(result.data);
    renderPagination();
    $('#result-count').textContent = `${result.meta.total.toLocaleString('vi-VN')} sản phẩm`;
  } catch (error) {
    console.error('Không thể tải sản phẩm:', error);
    productGrid.innerHTML = `<div class="error-state">${escapeHtml(error.message)}. Hãy kiểm tra API đang chạy rồi thử tải lại.</div>`;
    $('#result-count').textContent = '';
  }
}

function setAuthMode(mode) {
  const isRegister = mode === 'register';
  $('#auth-title').textContent = isRegister ? 'Tạo tài khoản mới' : 'Chào mừng trở lại';
  $('#auth-description').textContent = isRegister
    ? 'Điền thông tin để tạo tài khoản DoCongNghe.'
    : 'Đăng nhập để tiếp tục trải nghiệm mua sắm.';
  $('#auth-form').innerHTML = `
    ${isRegister ? '<label>Họ và tên<input name="fullName" autocomplete="name" minlength="2" required /></label>' : ''}
    <label>Email<input name="email" type="email" autocomplete="email" required /></label>
    ${isRegister ? '<label>Số điện thoại<input name="phone" type="tel" inputmode="numeric" pattern="0[0-9]{9}" placeholder="0912345678" required /></label>' : ''}
    <label>Mật khẩu<input name="password" type="password" autocomplete="${isRegister ? 'new-password' : 'current-password'}" minlength="${isRegister ? '8' : '1'}" required /></label>
    <button class="primary-button" type="submit">${isRegister ? 'Đăng ký' : 'Đăng nhập'}</button>
  `;
  $('#auth-switch').innerHTML = isRegister
    ? 'Đã có tài khoản? <button type="button" data-auth-mode="login">Đăng nhập</button>'
    : 'Chưa có tài khoản? <button type="button" data-auth-mode="register">Đăng ký ngay</button>';
}

function openAuth(mode = 'login') {
  setAuthMode(mode);
  dialogs.auth.showModal();
}

function updateAccountButton() {
  const button = $('#account-button');
  button.textContent = state.user ? `Xin chào, ${state.user.fullName}` : 'Đăng nhập';
  button.title = state.user ? 'Nhấn để đăng xuất' : 'Đăng nhập hoặc đăng ký';
}

function updateCartCount() {
  $('#cart-count').textContent = state.cart.reduce((total, item) => total + item.quantity, 0);
}

function addToCart(product) {
  if (!product.inStock) {
    showToast('Sản phẩm hiện đã hết hàng.', true);
    return;
  }
  const item = state.cart.find((entry) => entry.productId === product.productId);
  if (item) item.quantity += 1;
  else state.cart.push({
    productId: product.productId,
    name: product.name,
    brand: product.brand,
    price: product.price,
    quantity: 1,
  });
  saveCart();
  showToast(`Đã thêm ${product.name} vào giỏ hàng.`);
}

async function fetchProduct(productId) {
  try {
    const result = await api(`/products/${encodeURIComponent(productId)}`);
    return result.data;
  } catch (error) {
    showToast(error.message, true);
    return null;
  }
}

async function showProductDetail(productId) {
  const product = await fetchProduct(productId);
  if (!product) return;
  $('#detail-content').innerHTML = `
    <div class="detail-layout">
      ${productVisual(product, 'detail-visual')}
      <div class="detail-copy">
        <span class="product-category">${escapeHtml(product.category || 'Công nghệ')}</span>
        <p class="detail-brand">${escapeHtml(product.brand || 'Thương hiệu')}</p>
        <h2 id="detail-title">${escapeHtml(product.name)}</h2>
        <p class="product-price">${formatPrice(product.price)}</p>
        <p class="description">${escapeHtml(product.description || 'Chưa có mô tả cho sản phẩm này.')}</p>
        <p class="detail-brand">${product.inStock ? `Còn hàng · ${Number(product.stock)} sản phẩm` : 'Hiện đã hết hàng'}</p>
        <button class="primary-button" type="button" data-action="detail-add" data-id="${Number(product.productId)}" ${product.inStock ? '' : 'disabled'}>
          ${product.inStock ? 'Thêm vào giỏ hàng' : 'Hết hàng'}
        </button>
      </div>
    </div>
  `;
  attachProductImageFallback($('#detail-content'));
  dialogs.detail.showModal();
}

function renderCart() {
  const items = $('#cart-items');
  const summary = $('#cart-summary');
  const checkoutButton = $('#checkout-start');
  if (!state.cart.length) {
    items.innerHTML = '<div class="cart-empty">Giỏ hàng của bạn đang trống.</div>';
    summary.innerHTML = '';
    checkoutButton.disabled = true;
    return;
  }
  checkoutButton.disabled = false;

  items.innerHTML = state.cart.map((item) => `
    <div class="cart-row">
      <div class="cart-product">${thumbnail(item)}<strong>${escapeHtml(item.name)}</strong><small>${escapeHtml(item.brand || '')} · ${formatPrice(item.price)}</small></div>
      <div class="quantity-control">
        <button type="button" data-cart-action="decrease" data-id="${item.productId}" aria-label="Giảm số lượng">−</button>
        <span>${item.quantity}</span>
        <button type="button" data-cart-action="increase" data-id="${item.productId}" aria-label="Tăng số lượng">+</button>
      </div>
      <strong class="cart-line-total">${formatPrice(item.price * item.quantity)}</strong>
      <button class="remove-item" type="button" data-cart-action="remove" data-id="${item.productId}" aria-label="Xóa ${escapeHtml(item.name)} khỏi giỏ">×</button>
    </div>
  `).join('');
  const total = state.cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
  summary.innerHTML = `<span>Tạm tính</span><strong>${formatPrice(total)}</strong>`;
}

function cartTotal() {
  return state.cart.reduce((sum, item) => sum + item.price * item.quantity, 0);
}

async function loadCreditHint() {
  const hint = $('#credit-hint');
  hint.textContent = 'Đang kiểm tra hạn mức ví...';
  hint.classList.remove('error');
  try {
    const result = await api('/wallet');
    const wallet = result.data;
    hint.textContent = wallet.status === 'Hoạt động'
      ? `Hạn mức còn lại: ${formatPrice(wallet.availableAmount)}`
      : `Ví chưa hoạt động (${wallet.status}). Liên hệ quản trị viên để được cấp hạn mức.`;
    if (wallet.status !== 'Hoạt động') hint.classList.add('error');
  } catch (error) {
    hint.textContent = error.message;
    hint.classList.add('error');
  }
}

function openCheckout() {
  if (!state.cart.length) {
    showToast('Giỏ hàng đang trống.', true);
    return;
  }
  if (!state.token) {
    dialogs.cart.close();
    openAuth('login');
    showToast('Đăng nhập trước khi đặt hàng.');
    return;
  }
  const form = $('#checkout-form');
  $('#checkout-total').innerHTML = `<span>Tổng đơn hàng</span><strong>${formatPrice(cartTotal())}</strong>`;
  if (state.user?.phone && !form.elements.shippingPhone.value) {
    form.elements.shippingPhone.value = state.user.phone;
  }
  $('#term-field').hidden = $('#payment-method').value !== 'installment';
  dialogs.cart.close();
  dialogs.checkout.showModal();
  loadCreditHint();
}

function newIdempotencyKey() {
  if (window.crypto?.randomUUID) return window.crypto.randomUUID();
  return `checkout-${Date.now()}-${Math.random().toString(36).slice(2, 12)}`;
}

function formatDate(value) {
  const date = new Date(value);
  return Number.isNaN(date.getTime()) ? 'Chưa xác định' : date.toLocaleDateString('vi-VN');
}

function renderOrderDetail(order) {
  const content = $('#order-detail-content');
  const paymentPlan = order.paymentMethod === 'Ví trả sau'
    ? 'Ví trả sau · đến hạn sau 30 ngày'
    : order.plan ? `Trả góp · ${order.plan.termMonths} tháng · lãi suất ${Number(order.plan.monthlyRate)*100}%/tháng` : 'Thanh toán thường';
  const items = order.items.map((item) => `
    <div class="order-item-row">
      <span>${thumbnail(item)}${escapeHtml(item.name)} <small>× ${Number(item.quantity)}</small></span>
      <strong>${formatPrice(Number(item.unitPrice) * Number(item.quantity))}</strong>
    </div>
  `).join('');
  const schedules = order.schedules.map((schedule) => {
    const amount = Number(schedule.principalDue) + Number(schedule.interestDue) + Number(schedule.lateFee);
    const paid = schedule.status === 'Đã trả';
    return `
      <div class="schedule-row">
        <div>
          <strong>${order.paymentMethod === 'Ví trả sau' ? 'Khoản thanh toán' : `Kỳ ${Number(schedule.periodNo)}`}</strong>
          <small>Hạn thanh toán: ${formatDate(schedule.dueDate)} · ${escapeHtml(schedule.status)}</small>
        </div>
        <strong class="schedule-amount">${formatPrice(amount)}</strong>
        ${paid
          ? '<span class="paid-badge">Đã thanh toán</span>'
          : `<button class="primary-button schedule-pay" type="button" data-action="pay-schedule" data-order-id="${Number(order.orderId)}" data-schedule-id="${Number(schedule.scheduleId)}">Thanh toán ảo</button>`}
      </div>
    `;
  }).join('');

  content.innerHTML = `
    <div class="modal-kicker">CHI TIẾT ĐƠN HÀNG #${Number(order.orderId)}</div>
    <h2 id="order-detail-title">Đơn hàng của bạn</h2>
    <p class="modal-description">${escapeHtml(paymentPlan)} · ${escapeHtml(order.status)}</p>
    <div class="order-detail-items">${items}</div>
    <div class="cart-summary order-total"><span>Tổng đơn hàng</span><strong>${formatPrice(order.totalAmount)}</strong></div>
    <div class="order-shipping"><strong>Giao đến</strong><span>${escapeHtml(order.shippingAddress)}</span><small>${escapeHtml(order.shippingPhone)}</small></div>
    <h3 class="schedule-title">Lịch thanh toán</h3>
    <div class="schedule-list">${schedules || '<p class="cart-empty">Không có lịch thanh toán.</p>'}</div>
    <p class="checkout-note">Thanh toán ảo chỉ cập nhật trạng thái và hạn mức trong hệ thống; không phát sinh giao dịch tiền thật.</p>
  `;
}

async function openOrderDetail(orderId) {
  try {
    const result = await api(`/orders/${encodeURIComponent(orderId)}`);
    renderOrderDetail(result.data);
    dialogs.orders.close();
    dialogs.orderDetail.showModal();
  } catch (error) {
    showToast(error.message, true);
  }
}

async function loadOrders() {
  if (!state.token) {
    openAuth('login');
    showToast('Đăng nhập để xem đơn hàng.');
    return;
  }
  const list = $('#orders-list');
  list.innerHTML = '<div class="loading-state"><span class="spinner"></span> Đang tải đơn hàng...</div>';
  dialogs.orders.showModal();
  try {
    const result = await api('/orders');
    if (!result.data.length) {
      list.innerHTML = '<div class="cart-empty">Bạn chưa có đơn hàng nào.</div>';
      return;
    }
    list.innerHTML = result.data.map((order) => `
      <article class="order-card">
        <div>
          <strong>Đơn hàng #${Number(order.orderId)}</strong>
          <small>${escapeHtml(order.paymentMethod)} · ${escapeHtml(order.status)} · ${formatDate(order.createdAt)}</small>
        </div>
        <strong class="schedule-amount">${formatPrice(order.totalAmount)}</strong>
        <button type="button" class="reset-button" data-action="view-order" data-order-id="${Number(order.orderId)}">Chi tiết</button>
      </article>
    `).join('');
  } catch (error) {
    list.innerHTML = `<div class="error-state">${escapeHtml(error.message)}</div>`;
  }
}

async function submitCheckout(event) {
  event.preventDefault();
  const form = event.currentTarget;
  const submitButton = form.querySelector('button[type="submit"]');
  const body = Object.fromEntries(new FormData(form).entries());
  body.items = state.cart.map((item) => ({ productId: item.productId, quantity: item.quantity }));
  const checkoutSlot = 'checkout-' + state.user.userId;
  const signature = JSON.stringify(body);
  const pending = JSON.parse(sessionStorage.getItem(checkoutSlot) || 'null');
  body.idempotencyKey = pending?.signature === signature ? pending.key : newIdempotencyKey();
  sessionStorage.setItem(checkoutSlot, JSON.stringify({signature,key:body.idempotencyKey}));
  if (body.paymentMethod === 'installment') body.termMonths = Number(body.termMonths);
  else delete body.termMonths;

  submitButton.disabled = true;
  submitButton.textContent = 'Đang tạo đơn hàng...';
  try {
    const result = await api('/orders', { method: 'POST', body: JSON.stringify(body) });
    sessionStorage.removeItem(checkoutSlot);
    state.cart = [];
    saveCart();
    form.reset();
    $('#term-field').hidden = true;
    dialogs.checkout.close();
    renderCart();
    renderOrderDetail(result.data);
    dialogs.orderDetail.showModal();
    showToast('Đặt hàng thành công. Bạn có thể thanh toán ảo theo lịch.');
  } catch (error) {
    showToast(error.message, true);
  } finally {
    submitButton.disabled = false;
    submitButton.textContent = 'Xác nhận đặt hàng';
  }
}

async function paySchedule(button) {
  button.disabled = true;
  button.textContent = 'Đang xử lý...';
  try {
    const orderId = button.dataset.orderId;
    const scheduleId = Number(button.dataset.scheduleId);
    await api(`/orders/${encodeURIComponent(orderId)}/payments`, {
      method: 'POST',
      body: JSON.stringify({ scheduleId }),
    });
    const result = await api(`/orders/${encodeURIComponent(orderId)}`);
    renderOrderDetail(result.data);
    showToast('Thanh toán ảo thành công.');
  } catch (error) {
    showToast(error.message, true);
    button.disabled = false;
    button.textContent = 'Thanh toán ảo';
  }
}

function updateCartItem(productId, action) {
  const item = state.cart.find((entry) => entry.productId === productId);
  if (!item) return;
  if (action === 'remove' || (action === 'decrease' && item.quantity === 1)) {
    state.cart = state.cart.filter((entry) => entry.productId !== productId);
  } else if (action === 'increase') {
    item.quantity += 1;
  } else if (action === 'decrease') {
    item.quantity -= 1;
  }
  saveCart();
  renderCart();
}

$('#filter-form').addEventListener('submit', (event) => {
  event.preventDefault();
  const formData = new FormData(event.currentTarget);
  state.filters = Object.fromEntries([...formData.entries()].map(([key, value]) => [key, String(value).trim()]));
  loadProducts(1);
});

$('#quick-search').addEventListener('submit', (event) => {
  event.preventDefault();
  const query = $('#quick-query').value.trim();
  $('#filter-query').value = query;
  state.filters = { ...state.filters, q: query };
  loadProducts(1);
  $('#products').scrollIntoView({ behavior: 'smooth' });
});

$('#reset-filters').addEventListener('click', () => {
  $('#filter-form').reset();
  $('#quick-query').value = '';
  state.filters = {};
  loadProducts(1);
});

productGrid.addEventListener('click', async (event) => {
  const button = event.target.closest('button[data-action]');
  if (!button) return;
  const productId = Number(button.dataset.id);
  if (button.dataset.action === 'detail') {
    await showProductDetail(productId);
    return;
  }
  const product = await fetchProduct(productId);
  if (product) addToCart(product);
});

$('#pagination').addEventListener('click', (event) => {
  const button = event.target.closest('button[data-page]');
  if (button && !button.disabled) loadProducts(Number(button.dataset.page));
});

$('#account-button').addEventListener('click', () => {
  if (!state.user) {
    openAuth('login');
    return;
  }
  state.token = null;
  state.user = null;
  localStorage.removeItem('dcn_token');
  updateAccountButton();
  showToast('Bạn đã đăng xuất.');
});

$('#auth-switch').addEventListener('click', (event) => {
  const button = event.target.closest('button[data-auth-mode]');
  if (button) setAuthMode(button.dataset.authMode);
});

$('#auth-form').addEventListener('submit', async (event) => {
  event.preventDefault();
  const form = event.currentTarget;
  const submitButton = form.querySelector('button[type="submit"]');
  const isRegister = Boolean(form.elements.fullName);
  const body = Object.fromEntries(new FormData(form).entries());
  submitButton.disabled = true;
  submitButton.textContent = isRegister ? 'Đang tạo tài khoản...' : 'Đang đăng nhập...';

  try {
    const result = await api(isRegister ? '/auth/register' : '/auth/login', {
      method: 'POST',
      body: JSON.stringify(body),
    });
    if (isRegister) {
      setAuthMode('login');
      $('#auth-form').elements.email.value = body.email;
      showToast('Đăng ký thành công. Hãy đăng nhập để tiếp tục.');
    } else {
      state.token = result.data.token;
      state.user = result.data.user;
      localStorage.setItem('dcn_token', state.token);
      updateAccountButton();
      dialogs.auth.close();
      showToast(`Xin chào ${state.user.fullName}!`);
    }
  } catch (error) {
    showToast(error.message, true);
    submitButton.disabled = false;
    submitButton.textContent = isRegister ? 'Đăng ký' : 'Đăng nhập';
  }
});

$('#cart-button').addEventListener('click', () => {
  renderCart();
  dialogs.cart.showModal();
});

$('#cart-items').addEventListener('click', (event) => {
  const button = event.target.closest('button[data-cart-action]');
  if (button) updateCartItem(Number(button.dataset.id), button.dataset.cartAction);
});

$('#checkout-start').addEventListener('click', openCheckout);
$('#payment-method').addEventListener('change', (event) => {
  $('#term-field').hidden = event.currentTarget.value !== 'installment';
});
$('#checkout-form').addEventListener('submit', submitCheckout);
$('#orders-button').addEventListener('click', loadOrders);
$('#orders-list').addEventListener('click', (event) => {
  const button = event.target.closest('button[data-action="view-order"]');
  if (button) openOrderDetail(Number(button.dataset.orderId));
});
$('#order-detail-content').addEventListener('click', (event) => {
  const button = event.target.closest('button[data-action="pay-schedule"]');
  if (button) paySchedule(button);
});

$('#detail-content').addEventListener('click', async (event) => {
  const button = event.target.closest('button[data-action="detail-add"]');
  if (!button) return;
  const product = await fetchProduct(Number(button.dataset.id));
  if (product) {
    addToCart(product);
    dialogs.detail.close();
  }
});

document.addEventListener('click', (event) => {
  const button = event.target.closest('[data-close]');
  if (button) dialogs[button.dataset.close.replace('-dialog', '').replace('order-detail','orderDetail')]?.close();
});

async function restoreSession() {
  if (!state.token) return;
  try {
    const result = await api('/auth/me');
    state.user = result.data;
    updateAccountButton();
  } catch (error) {
    console.warn('Phiên đăng nhập không còn hợp lệ:', error.message);
    state.token = null;
    state.user = null;
    localStorage.removeItem('dcn_token');
    showToast('Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.', true);
  }
}

updateCartCount();
updateAccountButton();
loadProducts();
restoreSession();
