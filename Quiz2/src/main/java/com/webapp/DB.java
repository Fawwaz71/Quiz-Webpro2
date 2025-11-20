package com.webapp;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB {
    public static Connection connect() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/quiz2db";
        String user = "root";
        String pass = "";
        return DriverManager.getConnection(url, user, pass);
    }
}
