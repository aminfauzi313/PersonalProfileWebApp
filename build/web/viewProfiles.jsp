<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .table-container { width: 90%; max-width: 1000px; margin: 50px auto; background: #1a1d23; padding: 20px; border-radius: 18px; box-shadow: 0 0 25px rgba(0, 255, 255, 0.2); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { color: #00eaff; text-align: left; border-bottom: 2px solid #2a2f38; padding: 10px; }
        td { padding: 12px; border-bottom: 1px solid #2a2f38; color: #e0e0e0; font-size: 14px; }
        tr:hover { background: #2a2f38; }
        
        /* Search Bar Styling */
        .search-container { margin-bottom: 20px; display: flex; gap: 10px; }
        .search-input { flex: 1; padding: 10px; border-radius: 10px; border: none; background: #2a2f38; color: white; outline: none; }
        .search-btn { width: 100px; padding: 10px; background: #00eaff; border: none; border-radius: 10px; cursor: pointer; font-weight: bold; }
    </style>
</head>
<body>

<div class="table-container">
    <h2>Registered Student Profiles</h2>

    <form action="viewProfiles.jsp" method="get" class="search-container">
        <input type="text" name="searchQuery" class="search-input" placeholder="Search by Student ID or Name...">
        <button type="submit" class="search-btn">Search</button>
    </form>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Student ID</th>
            <th>Programme</th>
            <th>Hobby</th>
            <th>Introduction</th>
        </tr>

        <%
            String search = request.getParameter("searchQuery");
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            
            try {
                con = DBConnection.getConnection();
                if (con != null) {
                    String sql = "SELECT * FROM profiles";
                    
                    // Update SQL if user is searching
                    if (search != null && !search.trim().isEmpty()) {
                        sql += " WHERE student_id LIKE ? OR name LIKE ?";
                        ps = con.prepareStatement(sql);
                        ps.setString(1, "%" + search + "%");
                        ps.setString(2, "%" + search + "%");
                    } else {
                        ps = con.prepareStatement(sql);
                    }

                    rs = ps.executeQuery();
                    while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><strong><%= rs.getString("name") %></strong></td>
            <td><%= rs.getString("student_id") %></td>
            <td><%= rs.getString("programme") %></td>
            <td><%= rs.getString("hobby") %></td>
            <td><%= (rs.getString("intro") != null) ? rs.getString("intro") : "-" %></td>
        </tr>
        <%
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            }
        %>
    </table>

    <a href="index.html">
        <button class="back-btn" style="width: 200px; margin-top:20px;">Register New Profile</button>
    </a>
</div>

</body>
</html>