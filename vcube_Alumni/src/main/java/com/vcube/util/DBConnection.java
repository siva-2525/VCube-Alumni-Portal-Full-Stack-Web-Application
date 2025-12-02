package com.vcube.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/vcube_alumni_db";
    private static final String USER = "root";
    private static final String PASS = "root"; // CHANGE TO YOUR PASSWORD

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("DB Connection Failed: " + e.getMessage());
        }
        return con;
    }
}