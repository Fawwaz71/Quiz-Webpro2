<%@ page import="com.webapp.UserDAO" %>
<%
    boolean success = true; // default to true
    if (request.getMethod().equalsIgnoreCase("POST")) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        success = dao.register(username, password); // update variable

        if (success) {
            response.sendRedirect("login.jsp");
            return;
        }
    }
%>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
    <h2>Create an Account</h2>
    <form method="post">
        <input type="text" name="username" placeholder="Username" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Register</button>
        <a class="button" href="login.jsp">Back to Login</a>

        <% if(request.getMethod().equalsIgnoreCase("POST") && !success){ %>
        <p style="margin-top:10px; text-align:center;">Registration failed. Try a different username.</p>
        <% } %>
    </form>
</div>
</body>
</html>
