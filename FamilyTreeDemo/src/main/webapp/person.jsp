<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, java.text.*" %>

<%
    // Tạo danh sách lưu vào session khi chưa có
    List<Map<String, String>> members = (List<Map<String, String>>) session.getAttribute("members");
    if (members == null) {
        members = new ArrayList<>();

        // Dữ liệu mẫu
        Map<String, String> m1 = Map.of("id", "P001", "name", "Trần Văn Bình", "gender", "Nam", "dob", "1925-02-15", "relation", "Con cả", "family", "Trần Gia");
        Map<String, String> m2 = Map.of("id", "P002", "name", "Trần Thị Hoa", "gender", "Nữ", "dob", "1930-09-10", "relation", "Con út", "family", "Trần Gia");

        members.add(new HashMap<>(m1));
        members.add(new HashMap<>(m2));

        session.setAttribute("members", members);
    }

    String action = request.getParameter("action");
    String editId = request.getParameter("id");
    Map<String,String> editMember = null;

    // ==================
    // Xử lý thêm (ADD)
    // ==================
    if ("add".equals(action)) {
        Map<String, String> newMem = new HashMap<>();
        newMem.put("id", "P" + String.format("%03d", members.size() + 1));
        newMem.put("name", request.getParameter("name"));
        newMem.put("gender", request.getParameter("gender"));
        newMem.put("dob", request.getParameter("dob"));
        newMem.put("relation", request.getParameter("relation"));
        newMem.put("family", request.getParameter("family"));
        members.add(newMem);
        session.setAttribute("members", members);
        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ==================
    // Xử lý xóa (DELETE)
    // ==================
    else if ("delete".equals(action)) {
        members.removeIf(m -> m.get("id").equals(editId));
        session.setAttribute("members", members);
        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ==================
    // Xử lý sửa (EDIT)
    // ==================
    else if ("edit".equals(action)) {
        for (Map<String,String> m : members) {
            if (m.get("id").equals(editId)) {
                editMember = m;
                break;
            }
        }
    }

    // ==================
    // Xử lý cập nhật (UPDATE)
    // ==================
    else if ("update".equals(action)) {
        for (Map<String,String> m : members) {
            if (m.get("id").equals(request.getParameter("id"))) {
                m.put("name", request.getParameter("name"));
                m.put("gender", request.getParameter("gender"));
                m.put("dob", request.getParameter("dob"));
                m.put("relation", request.getParameter("relation"));
                m.put("family", request.getParameter("family"));
            }
        }
        session.setAttribute("members", members);

        // 👉 Redirect để tránh bị submit lại và tránh sai trạng thái
        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ==================
    // HỦY SỬA — reset chế độ edit
    // ==================
    else if ("none".equals(action)) {
        response.sendRedirect(request.getRequestURI());
        return;
    }

%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Demo Quản lý thành viên (JSP-only)</title>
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

    <h2 class="text-primary">👨‍👩‍👧‍👦 Quản lý Thành viên (DEMO – JSP Only)</h2>

    <!-- Form thêm / sửa -->
 <form class="row g-3 mt-3 mb-4 p-3 bg-white shadow-sm rounded" method="post">

    <% if (editMember != null) { %>
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= editMember.get("id") %>">
    <% } else { %>
        <input type="hidden" name="action" value="add">
    <% } %>

    <div class="col-md-4">
        <label>Họ tên</label>
        <input class="form-control" name="name" required 
               value="<%= editMember != null ? editMember.get("name") : "" %>">
    </div>

    <div class="col-md-2">
        <label>Giới tính</label>
        <select class="form-select" name="gender">
            <option value="Nam" <%= (editMember!=null && "Nam".equals(editMember.get("gender")))?"selected":"" %>>Nam</option>
            <option value="Nữ" <%= (editMember!=null && "Nữ".equals(editMember.get("gender")))?"selected":"" %>>Nữ</option>
        </select>
    </div>

    <div class="col-md-3">
        <label>Ngày sinh</label>
        <input type="date" class="form-control" name="dob"
               value="<%= editMember != null ? editMember.get("dob") : "" %>">
    </div>

    <div class="col-md-3">
        <label>Quan hệ</label>
        <input class="form-control" name="relation"
               value="<%= editMember != null ? editMember.get("relation") : "" %>">
    </div>

    <div class="col-md-4">
        <label>Dòng họ</label>
        <input class="form-control" name="family"
               value="<%= editMember != null ? editMember.get("family") : "" %>">
    </div>

    <div class="col-12">
        <button type="submit" class="btn btn-primary" formaction="<%= request.getRequestURI() %>">
            <%= editMember != null ? "💾 Cập nhật" : "➕ Thêm" %>
        </button>

        <% if (editMember != null) { %>
            <a href="<%= request.getRequestURI() %>?action=none" class="btn btn-secondary">❌ Hủy sửa</a>
        <% } %>
    </div>
</form>


    <!-- Bảng danh sách -->
    <table class="table table-bordered table-hover bg-white shadow-sm">
        <thead class="table-primary">
            <tr>
                <th>ID</th>
                <th>Họ tên</th>
                <th>Giới tính</th>
                <th>Ngày sinh</th>
                <th>Quan hệ</th>
                <th>Dòng họ</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>
            <% for (Map<String, String> m : members) { %>
            <tr>
                <td><%= m.get("id") %></td>
                <td><%= m.get("name") %></td>
                <td><%= m.get("gender") %></td>
                <td><%= m.get("dob") %></td>
                <td><%= m.get("relation") %></td>
                <td><%= m.get("family") %></td>

                <td>
                    <a class="btn btn-warning btn-sm"
                       href="?action=edit&id=<%= m.get("id") %>">Sửa</a>

                    <a class="btn btn-danger btn-sm"
                       href="?action=delete&id=<%= m.get("id") %>"
                       onclick="return confirm('Xóa thật không?');">Xóa</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>

</div>

</body>
</html>
