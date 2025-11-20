<%@ page import="java.sql.*" %>
<%
    try {
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/quiz2db",
                "root",
                ""
        );
        out.println("OK: DB Connected!");
    } catch(Exception e){
        out.println("ERROR: " + e);
    }
%>
