<%-- 
    Document   : view_all_complaints
    Created on : Jul 2, 2025, 9:21:18 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Complaints</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                padding: 0;
                background-color: #F8F9FA; 
                color: #2D3436;
            }
            .header {
                background-color: #2C3E50; 
                color: white;
                padding: 20px;
                text-align: center;
                font-size: 24px;
            }
            .menu {
                background-color: #F4C430; 
                padding: 10px;
                text-align: center;
                text-decoration: none;
                color: #2D3436;
                font-weight: bold;
                position: relative;
            }
            .menu a {
                margin: 0 15px;
                text-decoration: none;
                color: #2D3436;
                font-weight: bold;
            }
            .container {
                width: 90%;
                max-width: 1100px;
                margin: 40px auto;
                background-color: #ffffff;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }
            h2 {
                text-align: center;
                color: #0f3460;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                text-align: left;
            }
            th, td {
                padding: 12px 15px;
                border-bottom: 1px solid #ccc;
            }
            th {
                background-color: #0f3460;
                color: white;
            }
            tr:nth-child(even) {
                background-color: #f9f9f9;
            }
            tr:hover {
                background-color: #f1f1f1;
            }
            p {
                color: red;
                text-align: center;
            }
            .logout-dropdown {
                position: absolute;
                top: 10px;
                right: 20px;
                font-weight: bold;
            }
            .logout-btn {
                background: none;
                border: none;
                cursor: pointer;
                font-size: 20px;
                color: #2D3436;
                position: relative;
            }
            .logout-menu {
                display: none;
                position: absolute;
                right: 0;
                background-color: white;
                border: 1px solid #ccc;
                min-width: 120px;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
                z-index: 1000;
                border-radius: 5px;
                padding: 5px 0;
            }
            .logout-menu a {
                display: block;
                padding: 8px 15px;
                text-decoration: none;
                color: #2D3436;
                font-size: 14px;
            }
            .logout-menu a:hover {
                background-color: #f1f1f1;
            }
            footer {
                background-color: #2c3e50;
                color: white;
                padding: 20px;
                text-align: center;
                font-size: 14px;
                margin-top: 50px;
            }
        </style>
        <script>
            function toggleLogoutMenu() {
                var menu = document.getElementById("logoutMenu");
                menu.style.display = menu.style.display === "block" ? "none" : "block";
                document.addEventListener('click', function(event) {
                    if (!event.target.closest('.logout-dropdown')) {
                        menu.style.display = "none";
                    }
                }, { once: true });
            }
        </script>
    </head>
    <body>
        <div class="header">
            <h1>Street Light Management System</h1>
        </div>
        <div class="menu">
            <a href="view_all_complaints.jsp">View All Complaints</a>
            <a href="assign_complaints.jsp">Assign Complaints</a>
            <a href="view_all_feedback.jsp">View All Feedback</a>
            <a href="reports.jsp">Reports</a>
            <div class="logout-dropdown">
                <button class="logout-btn" onclick="toggleLogoutMenu()">
                    👤
                </button>
                <div class="logout-menu" id="logoutMenu">
                    <a href="logout.jsp">Logout</a>
                </div>
            </div>
        </div>
        <div class="container">
            <%
                String email = (String) session.getAttribute("email");
                String userType = (String) session.getAttribute("user_type");
                if (email == null || !"Admin".equals(userType)) {
                    response.sendRedirect("login.jsp");
                    return;
                }
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    con = com.util.DBConnection.getConnection();
                    stmt = con.createStatement();
                    String sql = "SELECT c.complaint_id, u.email AS user_email, " +
                                "CONCAT(c.district, ', ', c.place, ', ', c.landmark) AS location, " +
                                "c.description, c.complaint_date, c.status, " +
                                "seb.email AS assigned_email " +
                                "FROM complaints c " +
                                "JOIN users u ON c.user_id = u.user_id " +
                                "LEFT JOIN users seb ON c.assigned_to = seb.user_id " +
                                "ORDER BY c.complaint_date DESC";
                    rs = stmt.executeQuery(sql);
            %>
            <h2>All Complaints</h2>
            <table>
                <tr>
                    <th>Complaint ID</th>
                    <th>Resident Email</th>
                    <th>Location</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Assigned To (SEB Email)</th>
                </tr>
                <%
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("complaint_id") %></td>
                    <td><%= rs.getString("user_email") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getTimestamp("complaint_date") %></td>
                    <td><%= rs.getString("status") %></td>
                    <td><%= rs.getString("assigned_email") != null ? rs.getString("assigned_email") : "Not Assigned" %></td>
                </tr>
                <%
                    }
                    rs.close();
                    stmt.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                }
                %>
            </table>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
