package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            // Loading the Derby Client Driver
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            // Connecting using the credentials found in your Properties window
            con = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/student_profiles", 
                "app", 
                "app"
            );
            
            // Helpful debug message for the Output window
            if (con != null) {
                System.out.println("Database Connected Successfully!");
            }

        } catch (Exception e) {
            // This will help diagnose if the password is still being rejected
            System.out.println("Database Connection Failed!");
            e.printStackTrace();
        }
        return con;
    }
}