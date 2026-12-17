<%-- 
    Document   : view_complaints.jsp
    Created on : Jul 1, 2025, 6:55:30 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My Complaints</title>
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
            }
            .menu a {
                margin: 0 15px;
                text-decoration: none;
                color: #2D3436;
                font-weight: bold;
            }
            .container {
                width: 90%;
                max-width: 1000px;
                margin: 40px auto;
                background: white;
                padding: 25px;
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
            }
            th {
                background-color: #0f3460;
                color: white;
                padding: 10px;
            }
            td {
                padding: 10px;
                text-align: center;
            }
            tr:nth-child(even) {
                background-color: #f0f4f8;
            }
            tr:hover {
                background-color: #e6f0ff;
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
        <div class="menu" style="position: relative;">
            <a href="complaint_form.jsp">Lodge Complaint</a>
            <a href="view_complaints.jsp">View My Complaint</a>
            <a href="feedback.jsp">Feedback</a>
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
            <h2>My Street Light Complaints</h2>
            <%
                String email = (String) session.getAttribute("email");
                if (email == null) {
                    response.sendRedirect("login.jsp");
                }
                
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                try {
                    con = com.util.DBConnection.getConnection();
                    stmt = con.createStatement();
                    String userSql = "SELECT user_id FROM users WHERE email='" + email + "'";
                    rs = stmt.executeQuery(userSql);
                    int userId = 0;
                    if (rs.next()) {
                    userId = rs.getInt("user_id");
                    }
                    rs.close();
                    String sql = "SELECT * FROM complaints WHERE user_id=" + userId + " ORDER BY complaint_date DESC";
                    rs = stmt.executeQuery(sql);
            %>
            <table border="1">
                <tr>
                    <th>Complaint ID</th>
                    <th>District</th>
                    <th>Place</th>
                    <th>Landmark</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Assigned To</th>
                </tr>
                <%
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("complaint_id") %></td>
                    <td><%= rs.getString("district") %></td>
                    <td><%= rs.getString("place") %></td>
                    <td><%= rs.getString("landmark") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getString("complaint_date") %></td>
                    <td><%= rs.getString("status") %></td>
                    <td>
                        <%
                            int assignedTo = rs.getInt("assigned_to");
                            if (rs.wasNull()) {
                                out.print("Unassigned");
                            } else {
                                Statement stmt2 = con.createStatement();
                                ResultSet rs2 = stmt2.executeQuery("SELECT name FROM users WHERE user_id=" + assignedTo);
                                if (rs2.next()) {
                                    out.print(rs2.getString("name"));
                                } else {
                                    out.print("Unknown");
                                }
                                rs2.close();
                                stmt2.close();
                            }
                        %>
                    </td>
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
