<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, java.text.*" %>

<%
    // Tạo danh sách hôn nhân nếu chưa có
    List<Map<String, String>> marriages = (List<Map<String, String>>) session.getAttribute("marriages");
    if (marriages == null) {
        marriages = new ArrayList<>();

        // Dữ liệu mẫu
        marriages.add(new HashMap<>(Map.of(
            "id","M001",
            "husband","Trần Văn Dũng",
            "wife","Phan Thị Hoa",
            "date","1970-03-12",
            "status","Đang sống cùng",
            "note","Gia đình mẫu mực"
        )));

        marriages.add(new HashMap<>(Map.of(
            "id","M002",
            "husband","Nguyễn Văn Hùng",
            "wife","Lê Thị Mai",
            "date","1999-07-20",
            "status","Đang sống cùng",
            "note",""
        )));

        session.setAttribute("marriages", marriages);
    }

    String action = request.getParameter("action");
    String editId = request.getParameter("id");
    Map<String,String> editMarriage = null;

    // ============= ADD =============
    if ("add".equals(action)) {
        Map<String,String> nm = new HashMap<>();
        nm.put("id", "M" + String.format("%03d", marriages.size() + 1));
        nm.put("husband", request.getParameter("husband"));
        nm.put("wife", request.getParameter("wife"));
        nm.put("date", request.getParameter("date"));
        nm.put("status", request.getParameter("status"));
        nm.put("note", request.getParameter("note"));
        marriages.add(nm);
        session.setAttribute("marriages", marriages);

        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ============= DELETE =============
    else if ("delete".equals(action)) {
        marriages.removeIf(m -> m.get("id").equals(editId));
        session.setAttribute("marriages", marriages);

        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ============= EDIT =============
    else if ("edit".equals(action)) {
        for (Map<String,String> m : marriages) {
            if (m.get("id").equals(editId)) {
                editMarriage = m;
                break;
            }
        }
    }

    // ============= UPDATE =============
    else if ("update".equals(action)) {
        for (Map<String,String> m : marriages) {
            if (m.get("id").equals(request.getParameter("id"))) {
                m.put("husband", request.getParameter("husband"));
                m.put("wife", request.getParameter("wife"));
                m.put("date", request.getParameter("date"));
                m.put("status", request.getParameter("status"));
                m.put("note", request.getParameter("note"));
            }
        }
        session.setAttribute("marriages", marriages);

        response.sendRedirect(request.getRequestURI());
        return;
    }

    // ============= CANCEL EDIT =============
    else if ("none".equals(action)) {
        response.sendRedirect(request.getRequestURI());
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Hôn nhân (JSP Demo)</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body { background: #f2f4f7 !important; }
        h2 { color: #0d6efd !important; }
        .btn-primary { background-color: #28a745 !important; border-color: #28a745 !important; }
        .btn-secondary { background-color: #6c757d !important; }
        .table-primary { background-color: #bfe0ff !important; color: #003c73; }
        .shadow-sm { box-shadow: 0 4px 12px rgba(0,0,0,0.1) !important; }
    </style>
</head>

<body>

<div class="container mt-4">

    <a href="index.jsp" class="btn btn-secondary mb-3">🏠 Quay lại trang chủ</a>

    <h2 class="text-primary">💍 Quản lý Hôn nhân (DEMO – JSP Only)</h2>

    <!-- Form thêm / sửa -->
<form class="row g-3 mt-3 mb-4 p-3 bg-white shadow-sm rounded" method="post">

    <% if (editMarriage != null) { %>
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= editMarriage.get("id") %>">
    <% } else { %>
        <input type="hidden" name="action" value="add">
    <% } %>

    <div class="col-md-4">
        <label>Chồng</label>
        <input class="form-control" name="husband" required
               value="<%= editMarriage != null ? editMarriage.get("husband") : "" %>">
    </div>

    <div class="col-md-4">
        <label>Vợ</label>
        <input class="form-control" name="wife" required
               value="<%= editMarriage != null ? editMarriage.get("wife") : "" %>">
    </div>

    <div class="col-md-4">
        <label>Ngày kết hôn</label>
        <input type="date" class="form-control" name="date"
               value="<%= editMarriage != null ? editMarriage.get("date") : "" %>">
    </div>

    <div class="col-md-4">
        <label>Tình trạng</label>
        <select class="form-select" name="status">
            <option value="Đang sống cùng"
                <%= (editMarriage!=null && "Đang sống cùng".equals(editMarriage.get("status")))?"selected":"" %>>
                Đang sống cùng
            </option>

            <option value="Đã ly hôn"
                <%= (editMarriage!=null && "Đã ly hôn".equals(editMarriage.get("status")))?"selected":"" %>>
                Đã ly hôn
            </option>

            <option value="Góa"
                <%= (editMarriage!=null && "Góa".equals(editMarriage.get("status")))?"selected":"" %>>
                Góa
            </option>
        </select>
    </div>

    <div class="col-md-8">
        <label>Ghi chú</label>
        <input class="form-control" name="note"
               value="<%= editMarriage != null ? editMarriage.get("note") : "" %>">
    </div>

    <div class="col-12">
        <button type="submit" class="btn btn-primary" 
                formaction="<%= request.getRequestURI() %>">
            <%= editMarriage != null ? "💾 Cập nhật" : "➕ Thêm" %>
        </button>

        <% if (editMarriage != null) { %>
            <a href="<%= request.getRequestURI() %>?action=none" 
               class="btn btn-secondary">❌ Hủy sửa</a>
        <% } %>
    </div>
</form>


    <!-- Danh sách -->
    <table class="table table-bordered table-hover bg-white shadow-sm">
        <thead class="table-primary">
            <tr>
                <th>Mã</th>
                <th>Chồng</th>
                <th>Vợ</th>
                <th>Ngày kết hôn</th>
                <th>Tình trạng</th>
                <th>Ghi chú</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>
            <% for (Map<String, String> m : marriages) { %>
            <tr>
                <td><%= m.get("id") %></td>
                <td><%= m.get("husband") %></td>
                <td><%= m.get("wife") %></td>
                <td><%= m.get("date") %></td>
                <td><%= m.get("status") %></td>
                <td><%= m.get("note") %></td>

                <td>
                    <a class="btn btn-warning btn-sm"
                       href="?action=edit&id=<%= m.get("id") %>">Sửa</a>

                    <a class="btn btn-danger btn-sm"
                       href="?action=delete&id=<%= m.get("id") %>"
                       onclick="return confirm('Xóa thật không?');">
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
