<%@ page import="com.webapp.ItemDAO" %>
<%
    if(session.getAttribute("user_id") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    ItemDAO dao = new ItemDAO();
    String[] item = dao.getItem(id);

    if(request.getMethod().equalsIgnoreCase("POST")){
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        dao.updateItem(id, name, desc); // ignore failure
        response.sendRedirect("listItems.jsp");
    }
%>
<html>
<head>
    <link rel="stylesheet" href="style.css">
    <title>Edit Item</title>
</head>
<body>
<div class="card">
    <h2>Edit Item</h2>
    <form method="post">
        <input type="text" name="name" value="<%= item[1] %>" required>
        <textarea name="description" required><%= item[2] %></textarea>
        <button type="submit" class="button">Save</button>
        <a class="button delete" href="listItems.jsp">Cancel</a>
    </form>
</div>
</body>
</html>
