<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Family Tree Manager</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(120deg, #e8f0ff, #ffffff);
            font-family: 'Segoe UI', sans-serif;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-box {
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
            width: 400px;
            padding: 30px;
        }
        .form-control { border-radius: 8px; }
        .btn-login { width: 100%; border-radius: 8px; }
        h2 { font-weight: 700; color: #0d6efd; }
    </style>
</head>
<body>
    <div class="login-box">
        <h2 class="text-center mb-4">🔐 Đăng nhập hệ thống</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger text-center">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="login" method="post">
            <div class="mb-3">
                <label for="username" class="form-label">Tên đăng nhập</label>
                <input type="text" id="username" name="username" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Mật khẩu</label>
                <input type="password" id="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary btn-login mt-3">Đăng nhập</button>
        </form>

        <p class="text-center mt-4 text-muted">© 2025 Family Tree Manager</p>
    </div>
</body>
</html>
