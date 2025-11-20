<%@ page contentType="text/html; charset=UTF-8" %> 
<%
    // Chặn truy cập nếu chưa đăng nhập
    String currentUser = (String) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang chủ - Quản lý Cây Gia Phả</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { background: linear-gradient(135deg, #e8f0ff, #f7faff); font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: #0d6efd; }
        .navbar-brand { font-weight: bold; color: #fff !important; }
        .nav-link { color: #f8f9fa !important; transition: color 0.2s; }
        .nav-link:hover { color: #ffe082 !important; }
        .card { border: none; border-radius: 1rem; transition: transform .2s, box-shadow .2s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 6px 20px rgba(0,0,0,0.15); }
        footer { margin-top: 60px; font-size: 0.9em; color: #777; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">🌳 Family Tree Manager</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Trang chủ</a></li>
                    <li class="nav-item">
                        <span class="nav-link text-warning">👋 Xin chào, <b><%= currentUser %></b></span>
                    </li>
                    <li class="nav-item"><a class="nav-link" href="logout">Thoát</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Nội dung chính -->
    <div class="container py-5">
        <h1 class="text-center text-primary mb-4">🌿 Hệ thống Quản lý Cây Gia Phả</h1>
        <p class="text-center mb-5 text-muted">Chào mừng <b><%= currentUser %></b>! Hãy chọn một chức năng bên dưới để bắt đầu.</p>

        <div class="row justify-content-center g-4">
            <div class="col-md-3">
                <div class="card text-center p-4">
                    <h4 class="text-primary mb-3">🏠 Dòng họ</h4>
                    <p class="text-muted">Quản lý thông tin các dòng họ và chi nhánh.</p>
                    <a href="family.jsp" class="btn btn-primary">Xem chi tiết</a>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center p-4">
                    <h4 class="text-success mb-3">👨‍👩‍👧‍👦 Thành viên</h4>
                    <p class="text-muted">Thêm, sửa, xóa thông tin thành viên trong dòng họ.</p>
                    <a href="person.jsp" class="btn btn-success">Xem chi tiết</a>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center p-4">
                    <h4 class="text-warning mb-3">💍 Hôn nhân</h4>
                    <p class="text-muted">Theo dõi quan hệ vợ chồng, tình trạng hôn nhân.</p>
                    <a href="marriage.jsp" class="btn btn-warning text-white">Xem chi tiết</a>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card text-center p-4">
                    <h4 class="text-danger mb-3">👪 Cha - Con</h4>
                    <p class="text-muted">Xem và cập nhật quan hệ cha mẹ - con cái.</p>
                    <a href="parentchild.jsp" class="btn btn-danger">Xem chi tiết</a>
                </div>
            </div>

            <!-- 🌳 Cây Gia Phả -->
            <div class="col-md-3">
                <div class="card text-center p-4">
                    <h4 class="text-info mb-3">🌳 Cây Gia Phả</h4>
                    <p class="text-muted">Hiển thị sơ đồ cây gia phả của dòng họ.</p>
                    <a href="tree.jsp" class="btn btn-info text-white">Xem Cây</a>
                </div>
            </div>
        </div>

        <footer class="text-center mt-5">
            <p>© 2025 Family Tree Manager </p>
        </footer>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
