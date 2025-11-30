package com.mycompany.mavenproject3.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/martmini24h"
            + "?useUnicode=true"
            + "&characterEncoding=UTF-8"
            + "&autoReconnect=true"
            + "&serverTimezone=UTC";

    private static final String USER = "root";
    private static final String PASS = "123456";  
    
    public static Connection getConnection() {
        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(URL, USER, PASS);

        } catch (Exception e) {
            System.out.println("❌ Kết nối database thất bại!");
            e.printStackTrace();
            return null;
        }
    }
}
