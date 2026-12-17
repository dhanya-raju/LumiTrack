<%-- 
    Document   : maintenance_tasks
    Created on : Jul 1, 2025, 8:54:30 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@ page import="javax.mail.MessagingException" %>
<%@ page import="com.util.EmailSender" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Maintenance Tasks</title>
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
                max-width: 1000px;
                margin: 40px auto;
                background: white;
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
            input[type="submit"] {
                background-color: #1a73e8;
                color: white;
                padding: 8px 16px;
                border: none;
                border-radius: 5px;
                font-size: 14px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #155ab6;
            }
            p {
                text-align: center;
                font-weight: bold;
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
            <a href="maintenance_tasks.jsp">Maintenance Tasks</a>
            <a href="view_feedbacks.jsp">View All Feedback</a>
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
                if (email == null || !"SEB".equals(userType)) {
                    response.sendRedirect("login.jsp");
                }
                
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                int userId = 0;
                try {
                    con = com.util.DBConnection.getConnection();
                    stmt = con.createStatement();
                    String getUserSql = "SELECT user_id FROM users WHERE email='" + email + "'";
                    rs = stmt.executeQuery(getUserSql);
                    if (rs.next()) {
                        userId = rs.getInt("user_id");
                    }
                    rs.close();
                    String resolveId = request.getParameter("resolve_id");
                    if (resolveId != null) {
                        String updateSql = "UPDATE complaints SET status='Resolved' WHERE complaint_id=" + resolveId;
                        stmt.executeUpdate(updateSql);
                        String getEmailSQL = "SELECT " + "u.email AS resident_email, " + "(SELECT email FROM users WHERE user_type='admin' LIMIT 1) AS admin_email " + "FROM complaints c JOIN users u ON c.user_id = u.user_id " + "WHERE c.complaint_id = " + resolveId;
                        ResultSet emailRs = stmt.executeQuery(getEmailSQL);
                        if (emailRs.next()) {
                            String residentEmail = emailRs.getString("resident_email");
                            String adminEmail = emailRs.getString("admin_email");
                            try {
                                String subject = "Complaint Resolved Notification";
                                String body = "Complaint ID " + resolveId + " has been marked as resolved by SEB.\n\nThank you.";
                                EmailSender.send(residentEmail, subject, "Dear Resident,\n\n" + body);
                                EmailSender.send(adminEmail, subject, "Dear Admin,\n\n" + body);
                                out.println("<p style='color:blue;'>Notifications sent to: " + residentEmail + " and " + adminEmail + "</p>");
                            } catch (MessagingException me) {
                                out.println("<p style='color:red;'>Email error: " + me.getMessage() + "</p>");
                            }
                        }
                        emailRs.close();
                    }
                    String sql = "SELECT complaint_id, description, complaint_date, status, " +
                                "CONCAT(district, ', ', place, ', ', landmark) AS location " +
                                "FROM complaints WHERE assigned_to=" + userId + " ORDER BY complaint_date DESC";

                    rs = stmt.executeQuery(sql);
            %>
            <h2>My Assigned Maintenance Tasks</h2>
            <table border="1">
                <tr>
                    <th>Complaint ID</th>
                    <th>Location</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                <%
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("complaint_id") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getString("complaint_date") %></td>
                    <td><%= rs.getString("status") %></td>
                    <td>
                        <%
                            String status = rs.getString("status");
                            if (!"Resolved".equalsIgnoreCase(status)) {
                        %>
                        <form method="post" style="display:inline;">
                        <input type="hidden" name="resolve_id" value="<%= rs.getInt("complaint_id") %>">
                        <input type="submit" value="Mark as Resolved">
                        </form>
                        <%
                            } else {
                                out.print("✔");
                            }
                        %>
                    </td>
                </tr>
            
                <%
                    }
                %>
                </table>
                <%
                    rs.close();
                    stmt.close();
                    con.close();
                    } catch (Exception e) {
                        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                    }
                %>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
