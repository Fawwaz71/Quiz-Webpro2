<%@ page import="com.webapp.UserDAO" %>
<%
    if(request.getMethod().equalsIgnoreCase("POST")){
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        UserDAO dao = new UserDAO();
        Integer userId = dao.login(user, pass);

        if(userId != null){
            session.setAttribute("user_id", userId);
            session.setAttribute("username", user);
            response.sendRedirect("listItems.jsp");
        }
    }
%>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
    <h2>Login</h2>
    <form method="post">
        <input type="text" name="username" placeholder="Username" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Login</button>
    </form>
    <a href="register.jsp">Create an account</a>
</div>
</body>
</html>
