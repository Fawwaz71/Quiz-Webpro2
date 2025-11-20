<%@ page import="com.webapp.ItemDAO" %>
<%
    if(session.getAttribute("user_id") == null){
        response.sendRedirect("login.jsp");
        return;
    }

    try {
        int id = Integer.parseInt(request.getParameter("id"));
        ItemDAO dao = new ItemDAO();
        dao.deleteItem(id); // ignores failure
    } catch(Exception e){
        e.printStackTrace(); // log to server only
    }

    response.sendRedirect("listItems.jsp");
%>
