<%
    if(session != null){
        session.invalidate(); // destroys session
    }
    response.sendRedirect("login.jsp");
%>
