<%-- 
    Document   : complaint_form.jsp
    Created on : Jul 1, 2025, 5:51:38 PM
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
        <title>Complaint Form</title>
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
            .form-container {
                background-color: white;
                width: 400px;
                margin: 50px auto;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }
            h2 {
                text-align: center;
                color: #0f3460;
            }
            input[type="text"],
            textarea {
                width: 100%;
                padding: 10px;
                margin-top: 8px;
                margin-bottom: 20px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }
            input[type="submit"] {
                width: 100%;
                background-color: #0f3460;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 6px;
                font-size: 16px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #1a5276;
            }
            p {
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
        <%
            if (session.getAttribute("email") == null || !"Resident".equals(session.getAttribute("user_type"))) {
                response.sendRedirect("login.jsp");
            }
        %>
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
        <div class="form-container">
            <h2>Submit a Street Light Complaint</h2>
            <form method="post">
                District: <input type="text" name="district" required><br><br>
                Place: <input type="text" name="place" required><br><br>
                Landmark: <textarea name="landmark" rows="3" placeholder="If any" required></textarea><br><br>
                Description: <textarea name="description" rows="4" required></textarea><br><br>
                <input type="submit" name="submit" value="Submit Complaint">
            </form>
            <%
                if (request.getParameter("submit") != null) {
                    String district = request.getParameter("district");
                    String place = request.getParameter("place");
                    String landmark = request.getParameter("landmark");
                    String description = request.getParameter("description");
                    String email = (String) session.getAttribute("email");
                    Connection con = null;
                    Statement stmt = null;
                    ResultSet rs = null;
                    try {
                        con = com.util.DBConnection.getConnection();
                        stmt=con.createStatement();
                        String sql = "SELECT user_id FROM users WHERE email='"+email+"'";
                        rs = stmt.executeQuery(sql);
                        if (rs.next()) {
                            int userId = rs.getInt("user_id");
                            String insertsql = "INSERT INTO complaints (user_id, district, place, landmark, description) VALUES ('" + userId + "','" + district + "','" + place + "','" + landmark + "','" + description + "')";
                            int row = stmt.executeUpdate(insertsql);
                            if (row > 0) {
            %>
            <p style="color:green;">Complaint submitted successfully!</p>
            <%
                        try {
                            String fullLocation = district + ", " + place + ", " + landmark;
                            String subject = "Streetlight Complaint Submitted";
                            String body = "Dear User,\n\nYour complaint has been submitted successfully.\n\nLocation: " + fullLocation + "\nDescription: " + description + "\n\nWe will resolve it soon.\n\nThank you!";
                            EmailSender.send(email, subject, body);
                            out.println("<p style='color:blue;'>A confirmation email has been sent to: " + email + "</p>");
                        } catch (MessagingException me) {
                            out.println("<p style='color:red;'>Email could not be sent: " + me.getMessage() + "</p>");
                        }
                            }
                        } else {
            %>
            <p style="color:red;">User not found in the database.</p>
            <%
                        }
                    rs.close();
                    stmt.close();
                    con.close();
                    } catch (Exception e) {
                        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                    }
                }
            %>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
