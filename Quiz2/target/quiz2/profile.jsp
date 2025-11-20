<%@ page import="com.webapp.UserDAO" %>
<%
    if(session.getAttribute("user_id")==null){
        response.sendRedirect("login.jsp"); return;
    }
    UserDAO dao = new UserDAO();
    String message = "";

    if(request.getMethod().equalsIgnoreCase("POST")){
        String oldPass = request.getParameter("oldpass");
        String newPass = request.getParameter("newpass");
        String confirmPass = request.getParameter("confirmpass");

        if(newPass.equals(confirmPass) && dao.changePassword((int)session.getAttribute("user_id"), oldPass, newPass)){
            message = "Password changed successfully!";
        } else {
            message = "Password change failed!";
        }
    }
%>
<html>
<head><link rel="stylesheet" href="style.css"><title>Profile</title></head>
<body>
<div class="card">
    <h2>Change Password</h2>
    <form method="post">
        <input type="password" name="oldpass" placeholder="Current Password" required><br>
        <input type="password" name="newpass" placeholder="New Password" required><br>
        <input type="password" name="confirmpass" placeholder="Confirm New Password" required><br>
        <button type="submit">Change</button>
    </form>
    <% if(!message.isEmpty()){ %>
    <p><%= message %></p>
    <% } %>
    <a class="button" href="listItems.jsp">Back to Items</a>
</div>
</body>
</html>
