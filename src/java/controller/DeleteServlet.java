package controller;

import util.DBConnection;
import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Statement;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            // This clears the table but keeps the structure
            st.executeUpdate("DELETE FROM profiles");
            
            // Also reset the auto-increment ID back to 1 (Derby syntax)
            st.executeUpdate("ALTER TABLE profiles ALTER COLUMN id RESTART WITH 1");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        // Go back to the list page which will now be empty
        response.sendRedirect("viewProfiles.jsp");
    }
}