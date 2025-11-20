<%@ page import="com.webapp.ItemDAO" %>
<%@ page import="java.util.List" %>
<%
    // Redirect to login if not logged in
    if(session.getAttribute("user_id") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int uid = (int) session.getAttribute("user_id");
    ItemDAO dao = new ItemDAO();

    // Get all items
    List<String[]> items = dao.getItems(uid);

    // Handle search
    String keyword = request.getParameter("search");
    List<String[]> filtered = (keyword != null && !keyword.isEmpty())
            ? dao.searchItems(uid, keyword)
            : items;
%>

<html>
<head>
    <link rel="stylesheet" href="style.css">
    <title>My Items</title>
    <script>
        function deleteItem(id){
            if(confirm("Delete this item?")) window.location.href="deleteItem.jsp?id="+id;
        }
    </script>
</head>
<body>
<div class="card">
    <h2>My Items</h2>

    <!-- Search Form -->
    <form method="get">
        <input type="text" name="search" placeholder="Search" value="<%= (keyword!=null)? keyword : "" %>">
        <button type="submit">Search</button>
    </form>

    <!-- Items Table -->
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Description</th>
            <th>Actions</th>
        </tr>
        <% for(String[] item : filtered){ %>
        <tr>
            <td><%= item[0] %></td>
            <td><%= item[1] %></td>
            <td><%= item[2] %></td>
            <td>
                <a class="action-btn" href="editItem.jsp?id=<%= item[0] %>">Edit</a>
                <a class="action-btn delete" href="javascript:deleteItem(<%= item[0] %>)">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

    <!-- Navigation Buttons -->
    <div class="top-buttons">
        <a class="button" href="addItem.jsp">Add Item</a>
        <a class="button" href="profile.jsp">Profile</a>
        <a class="button delete" href="logout.jsp">Logout</a>
    </div>
</div>
</body>
</html>
