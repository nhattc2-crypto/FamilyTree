<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%
    // Kiểm tra đăng nhập
    String currentUser = (String) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ====== KHỞI TẠO DANH SÁCH CHA-CON TRONG SESSION ======
    List<Map<String, String>> relations =
        (List<Map<String, String>>) session.getAttribute("relations");

    if (relations == null) {
        relations = new ArrayList<>();

        // Dữ liệu mẫu ban đầu (nếu cần)
        Map<String,String> r1 = Map.of(
            "id","R001","father","Trần Văn Dũng","mother","Phan Thị Hoa",
            "child","Trần Văn Tuấn","year","1975","note","Con trai cả"
        );
        Map<String,String> r2 = Map.of(
            "id","R002","father","Nguyễn Văn Hùng","mother","Lê Thị Mai",
            "child","Nguyễn Thị Phương","year","2003","note","Con gái út"
        );

        relations.add(new HashMap<>(r1));
        relations.add(new HashMap<>(r2));

        session.setAttribute("relations", relations);
    }

    // ====== XỬ LÝ ACTION ======
    String action = request.getParameter("action");
    String editId = request.getParameter("id");
    Map<String,String> editRel = null;
    
    

    if ("add".equals(action)) {
        Map<String,String> r = new HashMap<>();
        r.put("id", "R" + String.format("%03d", relations.size() + 1));
        r.put("father", request.getParameter("father"));
        r.put("mother", request.getParameter("mother"));
        r.put("child", request.getParameter("child"));
        r.put("year", request.getParameter("year"));
        r.put("note", request.getParameter("note"));
        relations.add(r);

        session.setAttribute("relations", relations);
        response.sendRedirect("parentchild.jsp");
        return;
    }

    if ("edit".equals(action)) {
        for (Map<String,String> r : relations) {
            if (r.get("id").equals(editId)) {
                editRel = r;
                break;
            }
        }
    }

    if ("update".equals(action)) {
        for (Map<String,String> r : relations) {
            if (r.get("id").equals(request.getParameter("id"))) {
                r.put("father", request.getParameter("father"));
                r.put("mother", request.getParameter("mother"));
                r.put("child", request.getParameter("child"));
                r.put("year", request.getParameter("year"));
                r.put("note", request.getParameter("note"));
            }
        }

        session.setAttribute("relations", relations);
        response.sendRedirect("parentchild.jsp");
        return;
    }// UPDATE
else if ("update".equals(action)) {
    for (Map<String,String> r : relations) {
        if (r.get("id").equals(request.getParameter("id"))) {
            r.put("father", request.getParameter("father"));
            r.put("mother", request.getParameter("mother"));
            r.put("child", request.getParameter("child"));
            r.put("year", request.getParameter("year"));
            r.put("note", request.getParameter("note"));
        }
    }
    session.setAttribute("relations", relations);
    response.sendRedirect("parentchild.jsp");
    return;
}


    if ("delete".equals(action)) {
        relations.removeIf(r -> r.get("id").equals(editId));
        session.setAttribute("relations", relations);
        response.sendRedirect("parentchild.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Cha - Con</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background:#0d6efd">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">🌳 Family Tree Manager</a>
    </div>
</nav>

<div class="container table-container mt-4">

     <a href="index.jsp" class="btn btn-secondary mb-3">🏠 Quay lại trang chủ</a>
    
    <h3 class="text-primary">👪 Quản lý Quan hệ Cha - Con</h3>

    <!-- FORM THÊM / SỬA -->
   <form class="row g-3 mt-3 mb-4 p-3 bg-white shadow-sm rounded" method="post">

       <% if (editRel != null) {%>
       <input type="hidden" name="action" value="update">
       <input type="hidden" name="id" value="<%= editRel.get("id")%>">
       <% } else { %>
       <input type="hidden" name="action" value="add">
       <% }%>

       <div class="col-md-4">
           <label>Cha</label>
           <input class="form-control" name="father" required
                  value="<%= editRel != null ? editRel.get("father") : ""%>">
       </div>

       <div class="col-md-4">
           <label>Mẹ</label>
           <input class="form-control" name="mother" required
                  value="<%= editRel != null ? editRel.get("mother") : ""%>">
       </div>

       <div class="col-md-4">
           <label>Con</label>
           <input class="form-control" name="child" required
                  value="<%= editRel != null ? editRel.get("child") : ""%>">
       </div>

       <div class="col-md-3">
           <label>Năm sinh</label>
           <input type="number" class="form-control" name="year"
                  value="<%= editRel != null ? editRel.get("year") : ""%>"
                  min="1900" max="2025">
       </div>

       <div class="col-md-9">
           <label>Ghi chú</label>
           <input class="form-control" name="note"
                  value="<%= editRel != null ? editRel.get("note") : ""%>">
       </div>

       <div class="col-12">
           <button type="submit" class="btn btn-primary" formaction="<%= request.getRequestURI()%>">
               <%= editRel != null ? "💾 Cập nhật" : "➕ Thêm"%>
           </button>

           <% if (editRel != null) {%>
           <a href="<%= request.getRequestURI()%>?action=none"
              class="btn btn-secondary">❌ Hủy sửa</a>
           <% } %>
       </div>
   </form>


    <!-- TABLE DANH SÁCH -->
    <table class="table table-hover mt-4">
        <thead class="table-primary">
            <tr>
                <th>ID</th>
                <th>Cha</th>
                <th>Mẹ</th>
                <th>Con</th>
                <th>Năm sinh</th>
                <th>Ghi chú</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>
            <% for (Map<String,String> r : relations) { %>
            <tr>
                <td><%= r.get("id") %></td>
                <td><%= r.get("father") %></td>
                <td><%= r.get("mother") %></td>
                <td><%= r.get("child") %></td>
                <td><%= r.get("year") %></td>
                <td><%= r.get("note") %></td>

                <td>
                    <a class="btn btn-warning btn-sm"
                       href="parentchild.jsp?action=edit&id=<%= r.get("id")%>">Sửa</a>


                    <a class="btn btn-danger btn-sm"
                       onclick="return confirm('Xóa thật không?');"
                       href="parentchild.jsp?action=delete&id=<%= r.get("id") %>">Xóa</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>

</div>

</body>
</html>
