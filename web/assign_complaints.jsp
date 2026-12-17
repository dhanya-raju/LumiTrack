<%-- 
    Document   : assign_complaints
    Created on : Jul 2, 2025, 9:43:37 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Assign Complaints</title>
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
                margin-bottom: 20px;
            }
            th, td {
                padding: 12px 15px;
                border-bottom: 1px solid #ccc;
                text-align: left;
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
            select, input[type="submit"] {
                padding: 6px 10px;
                font-size: 14px;
                border-radius: 4px;
                border: 1px solid #999;
            }
            input[type="submit"] {
                background-color: #0f3460;
                color: white;
                border: none;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #16213e;
            }
            .msg {
                text-align: center;
                font-weight: bold;
                margin-bottom: 15px;
            }
            .msg-success {
                color: green;
            }
            .msg-error {
                color: red;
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
                    String assignId = request.getParameter("assign_id");
                    String sebId = request.getParameter("seb_id");
                    if (assignId != null && sebId != null) {
                        String updateSql = "UPDATE complaints SET assigned_to=" + sebId + ", status='Assigned' WHERE complaint_id=" + assignId;
                        stmt.executeUpdate(updateSql);
            %>
                        <div class="msg msg-success">Complaint ID <%= assignId %> assigned successfully!</div>
            <%
                    }
                    ResultSet sebList = stmt.executeQuery("SELECT user_id, email FROM users WHERE user_type='seb'");
                    java.util.Map<Integer, String> sebMap = new java.util.HashMap<Integer, String>();
                    while (sebList.next()) {
                        sebMap.put(sebList.getInt("user_id"), sebList.getString("email"));
                    }
                    rs = stmt.executeQuery("SELECT c.complaint_id, u.email, " +
                                            "CONCAT(c.district, ', ', c.place, ', ', c.landmark) AS location, " +
                                            "c.description, c.complaint_date " +
                                            "FROM complaints c JOIN users u ON c.user_id = u.user_id " +
                                            "WHERE c.assigned_to IS NULL");

            %>
            <h2>Assign Complaints to SEB</h2>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Resident Email</th>
                    <th>Location</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Assign To (SEB)</th>
                </tr>
                <%
                    while (rs.next()) {
                        int complaintId = rs.getInt("complaint_id");
                %>
                <form method="post">
                <tr>
                    <td><%= complaintId %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getTimestamp("complaint_date") %></td>
                    <td>
                        <input type="hidden" name="assign_id" value="<%= complaintId %>">
                        <select name="seb_id" required>
                            <option value="">Select SEB</option>
                            <%
                                for (Integer id : sebMap.keySet()) {
                            %>
                            <option value="<%= id %>"><%= sebMap.get(id) %></option>
                            <%
                                }
                            %>
                        </select>
                        <input type="submit" value="Assign">
                    </td>
                </tr>
            </form>
            <%
                    }
                rs.close();
                stmt.close();
                con.close();
                } catch (Exception e) {
            %>
                    <div class="msg msg-error">Error: <%= e.getMessage() %></div>
            <%
                }
            %>
            </table>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
