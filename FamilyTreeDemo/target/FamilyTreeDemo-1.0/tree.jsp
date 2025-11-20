<%@ page contentType="text/html; charset=UTF-8" %>
<%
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
<title>Cây Gia Phả - Họ Trần</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
body {
    background: #f6f9ff;
    font-family: 'Segoe UI', sans-serif;
    text-align: center;
    padding: 20px;
}
h1 {
    color: #0d6efd;
    font-weight: 700;
    margin-bottom: 25px;
}
.back-btn {
    display: inline-block;
    background-color: #0d6efd;
    color: white;
    padding: 10px 18px;
    border-radius: 8px;
    text-decoration: none;
    margin-bottom: 20px;
    transition: 0.3s;
}
.back-btn:hover { background-color: #0944c5; transform: translateY(-2px); }

/* ===== Cây gia phả ===== */
.tree {
    display: flex;
    justify-content: center;
    align-items: center;
    overflow-x: auto;
    padding-bottom: 50px;
}
.tree ul {
    position: relative;
    padding-top: 30px;
    list-style-type: none;
    text-align: center;
}
.tree li {
    display: inline-block;
    vertical-align: top;
    text-align: center;
    position: relative;
    padding: 25px 15px 0 15px;
}

/* Vẽ đường nối */
.tree li::before,
.tree li::after {
    content: '';
    position: absolute;
    top: 0;
    border-top: 2px solid #ccc;
    width: 50%;
    height: 25px;
}
.tree li::before { left: -50%; border-right: 2px solid #ccc; }
.tree li::after { right: -50%; border-left: 2px solid #ccc; }

/* Ẩn đường nối thừa */
.tree li:only-child::before,
.tree li:only-child::after { display: none; }
.tree li:first-child::before { border: none; }
.tree li:last-child::after { border: none; }

/* ===== Hộp hiển thị người ===== */
.person {
    background: #fff;
    border: 2px solid #0d6efd;
    border-radius: 12px;
    padding: 10px 18px;
    min-width: 160px;
    display: inline-block;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    transition: transform 0.25s ease;
}
.person:hover { transform: scale(1.05); }

.male {
    background: #e8f0ff;
    border-color: #007bff;
}
.female {
    background: #ffeaf5;
    border-color: #ff66b2;
}

.person small {
    display: block;
    font-size: 13px;
    color: #555;
    line-height: 1.3;
}
.hidden { display: none; }
</style>
</head>

<body>

<a href="index.jsp" class="back-btn">⬅️ Trở về Trang chủ</a>
<h1>🌳 Cây Gia Phả - Họ Trần</h1>

<div class="tree">
    <ul>
        <!-- ĐỜI 1 -->
        <li>
            <div class="person male" onclick="toggleChildren(this)">
                <b>Trần Văn Tổ</b>
                <small>1900 - 1980<br>Ông tổ họ Trần<br>Quảng Nam</small>
            </div>

            <ul>
                <!-- ĐỜI 2 -->
                <li>
                    <div class="person male" onclick="toggleChildren(this)">
                        <b>Trần Văn Bình</b>
                        <small>1925 - 2005<br>Con trưởng<br>Đà Nẵng</small>
                    </div>
                    <ul>
                        <li>
                            <div class="person male">
                                <b>Trần Văn Dũng</b>
                                <small>1950 - nay<br>Kỹ sư xây dựng</small>
                            </div>
                        </li>
                        <li>
                            <div class="person female">
                                <b>Trần Thị Lan</b>
                                <small>1955 - nay<br>Giáo viên</small>
                            </div>
                        </li>
                    </ul>
                </li>

                <li>
                    <div class="person male" onclick="toggleChildren(this)">
                        <b>Trần Văn Cường</b>
                        <small>1930 - 2010<br>Con thứ<br>Huế</small>
                    </div>
                    <ul>
                        <li>
                            <div class="person male">
                                <b>Trần Văn Hùng</b>
                                <small>1960 - nay<br>Bác sĩ</small>
                            </div>
                        </li>
                        <li>
                            <div class="person female">
                                <b>Trần Thị Mai</b>
                                <small>1965 - nay<br>Nội trợ</small>
                            </div>
                        </li>
                    </ul>
                </li>

                <li>
                    <div class="person female" onclick="toggleChildren(this)">
                        <b>Trần Thị Hoa</b>
                        <small>1935 - 2015<br>Con út<br>Hội An</small>
                    </div>
                    <ul>
                        <li>
                            <div class="person male">
                                <b>Nguyễn Văn Phúc</b>
                                <small>1965 - nay<br>Kinh doanh</small>
                            </div>
                        </li>
                        <li>
                            <div class="person female">
                                <b>Nguyễn Thị Hạnh</b>
                                <small>1970 - nay<br>Nhân viên văn phòng</small>
                            </div>
                        </li>
                    </ul>
                </li>
            </ul>
        </li>
    </ul>
</div>

<footer class="text-center mt-4 text-muted">
    © 2025 Family Tree Manager 
</footer>

<script>
function toggleChildren(el) {
    const li = el.parentElement;
    const childUl = li.querySelector("ul");
    if (childUl) childUl.classList.toggle("hidden");
}
</script>

</body>
</html>
