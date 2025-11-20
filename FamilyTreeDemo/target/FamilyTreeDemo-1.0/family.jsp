<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%
    // Lấy danh sách dòng họ từ session
    List<Map<String, String>> families = (List<Map<String, String>>) session.getAttribute("families");

    // Khởi tạo nếu chưa có
    if (families == null) {
        families = new ArrayList<>();
        families.add(new HashMap<>(Map.of("id","F001","name","Trần Gia")));
        families.add(new HashMap<>(Map.of("id","F002","name","Nguyễn Gia")));
        session.setAttribute("families", families);
    }

    String action = request.getParameter("action");
    String editId = request.getParameter("id");
    Map<String,String> editFamily = null;

    // ===== ADD =====
    if ("add".equals(action)) {
        Map<String,String> newFam = new HashMap<>();
        newFam.put("id","F" + String.format("%03d", families.size()+1));
        newFam.put("name", request.getParameter("name"));
        families.add(newFam);

        session.setAttribute("families", families);
        response.sendRedirect("family.jsp");
        return;
    }

    // ===== DELETE =====
    else if ("delete".equals(action)) {
        families.removeIf(f -> f.get("id").equals(editId));

        session.setAttribute("families", families);
        response.sendRedirect("family.jsp");
        return;
    }

    // ===== EDIT MODE =====
    else if ("edit".equals(action)) {
        for (Map<String,String> f : families) {
            if (f.get("id").equals(editId)) {
                editFamily = f;
                break;
            }
        }
    }

    // ===== UPDATE =====
    else if ("update".equals(action)) {
        for (Map<String,String> f : families) {
            if (f.get("id").equals(request.getParameter("id"))) {
                f.put("name", request.getParameter("name"));
            }
        }

        session.setAttribute("families", families);
        response.sendRedirect("family.jsp"); // 🔥 Quan trọng để reset trạng thái
        return;
    }

    // ===== CANCEL EDIT =====
    else if ("none".equals(action)) {
        response.sendRedirect("family.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Dòng họ</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body { background: #f2f4f7 !important; }
        h2 { color: #0d6efd !important; }
        .btn-primary { background-color: #28a745 !important; border-color: #28a745 !important; }
        .btn-primary:hover { background-color: #218838 !important; }
        .btn-secondary { background-color: #6c757d !important; }
        .table-primary { background-color: #bfe0ff !important; color: #003c73; }
        .shadow-sm { box-shadow: 0 4px 12px rgba(0,0,0,0.1) !important; }
    </style>
</head>

<body>

<div class="container mt-4">

    <a href="index.jsp" class="btn btn-secondary mb-3">🏠 Quay lại trang chủ</a>

    <h2>🌿 Quản lý Dòng Họ</h2>

    <!-- Form ADD / EDIT -->
    <form class="row g-3 mt-3 mb-4 p-3 bg-white shadow-sm rounded" 
          method="post" 
          action="family.jsp">

        <% if (editFamily != null) { %>
            <h4 class="text-warning">✏️ Đang sửa: <%= editFamily.get("id") %></h4>
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= editFamily.get("id") %>">
        <% } else { %>
            <h4 class="text-success">➕ Thêm dòng họ mới</h4>
            <input type="hidden" name="action" value="add">
        <% } %>

        <div class="col-md-6">
            <label>Tên dòng họ</label>
            <input class="form-control" name="name" required
                   value="<%= editFamily != null ? editFamily.get("name") : "" %>">
        </div>

        <div class="col-12">
            <button type="submit" class="btn btn-primary">
                <%= editFamily != null ? "💾 Cập nhật" : "➕ Thêm" %>
            </button>

            <% if (editFamily != null) { %>
                <a href="family.jsp?action=none" class="btn btn-secondary">❌ Hủy sửa</a>
            <% } %>
        </div>

    </form>

    <!-- List -->
    <table class="table table-bordered table-hover bg-white shadow-sm">
        <thead class="table-primary">
            <tr>
                <th>Mã</th>
                <th>Tên dòng họ</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>
            <% for (Map<String,String> f : families) { %>
                <tr>
                    <td><%= f.get("id") %></td>
                    <td><%= f.get("name") %></td>

                    <td>
                        <a class="btn btn-warning btn-sm"
                           href="family.jsp?action=edit&id=<%= f.get("id") %>">
                           Sửa
                        </a>

                        <a class="btn btn-danger btn-sm"
                           href="family.jsp?action=delete&id=<%= f.get("id") %>"
                           onclick="return confirm('Xóa dòng họ này?');">
                           Xóa
                        </a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>

</div>

</body>
</html>
