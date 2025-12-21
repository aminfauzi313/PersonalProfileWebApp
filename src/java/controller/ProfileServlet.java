package controller;

import model.ProfileBean;
import util.DBConnection;
import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("--- Servlet Started ---");

        // 1. Get data
        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String programme = request.getParameter("programme");
        String hobby = request.getParameter("hobby");
        String intro = request.getParameter("intro"); 

        System.out.println("Data Received: " + name + ", " + studentId);

        // 2. Populate Bean
        ProfileBean profile = new ProfileBean();
        profile.setStudentId(studentId);
        profile.setName(name);
        profile.setEmail(email);
        profile.setProgramme(programme);
        profile.setHobby(hobby);
        profile.setIntro(intro); 

        // 3. Database Operation
        Connection con = null;
        try {
            System.out.println("Attempting DB Connection...");
            con = DBConnection.getConnection();
            
            if (con != null) {
                System.out.println("DB Connection Successful!");
                
                String sql = "INSERT INTO profiles (student_id, name, email, programme, hobby, intro) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, studentId);
                ps.setString(2, name);
                ps.setString(3, email);
                ps.setString(4, programme);
                ps.setString(5, hobby);
                ps.setString(6, intro);

                System.out.println("Executing SQL Insert...");
                int rowsInserted = ps.executeUpdate();
                
                if (rowsInserted > 0) {
                    System.out.println("SUCCESS: Row added to Database.");
                }
            } else {
                System.out.println("FAILED: Connection object is null. Check DBConnection.java");
            }

        } catch (Exception e) {
            System.out.println("CRITICAL ERROR: " + e.getMessage());
            e.printStackTrace(); 
        } finally {
            try { if (con != null) con.close(); } catch (Exception ex) {}
        }

        System.out.println("--- Servlet Finished, Redirecting ---");
        request.setAttribute("profile", profile);
        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
        rd.forward(request, response);
    }
}