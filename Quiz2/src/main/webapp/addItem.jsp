<%@ page import="com.webapp.ItemDAO" %>
<%
    if(session == null || session.getAttribute("user_id") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int uid = (int) session.getAttribute("user_id");

    if(request.getMethod().equalsIgnoreCase("POST")){
        String name = request.getParameter("name");
        String desc = request.getParameter("desc");
        ItemDAO dao = new ItemDAO();
        dao.addItem(uid, name, desc);
        response.sendRedirect("listItems.jsp");
    }
%>

<html>
<head>
    <title>Add Item</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="card">
    <h2>Add Item</h2>
    <form method="post">
        <input type="text" name="name" placeholder="Item Name" required><br>
        <textarea name="desc" placeholder="Description" required></textarea><br>
        <button type="submit">Add</button>
        <a href="listItems.jsp">Back</a>
    </form>
</div>

</body>
</html>
