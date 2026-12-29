# TechLife • Nhóm 2 • GitHub + Railway
Đưa toàn bộ nội dung đã giải nén lên GitHub để Dockerfile ở gốc, cạnh backend và frontend. Không đưa .env hoặc bản sao dữ liệu người dùng lên GitHub.
Tạo MySQL riêng trong Railway, thêm dịch vụ web từ GitHub, giữ nguyên thư mục gốc và lệnh chạy mặc định. Dockerfile sử dụng backend/online.cjs. Bản này dùng MySQL riêng, không đồng bộ dữ liệu bản Cloudflare.
Trong Variables của web, dùng các biến sau nếu dịch vụ tên MySQL.

    DB_HOST=${{MySQL.MYSQLHOST}}
    DB_PORT=${{MySQL.MYSQLPORT}}
    DB_USER=${{MySQL.MYSQLUSER}}
    DB_PASSWORD=${{MySQL.MYSQLPASSWORD}}
    DB_NAME=${{MySQL.MYSQLDATABASE}}
    DEMO_WALLET=true

Thêm JWT_SECRET bằng chuỗi bí mật riêng tạo với node -e "console.log(require('crypto').randomBytes(32).toString('hex'))". Không lưu giá trị này vào Git.
Ứng dụng tự nhập demo.sql chỉ khi database trống. Khi có bảng sẽ không nhập lại. Nếu khởi tạo bị ngắt, kiểm tra log và dùng CSDL thử trống mới, không xóa dữ liệu đang sử dụng.
DEMO_WALLET=true cấp ví 10 triệu đồng mô phỏng cho tài khoản mới. Dùng thông tin giả, không nhận thanh toán thật. Tắt tùy chọn này khi cần duyệt ví thủ công.
Khi thấy MySQL ready và TechLife listening, chọn Settings → Networking → Generate Domain. Kiểm tra /products, đăng ký thử rồi đặt hàng. Để gắn tên miền riêng chọn Custom Domain và nhập các bản ghi CNAME, TXT vào DNS.
