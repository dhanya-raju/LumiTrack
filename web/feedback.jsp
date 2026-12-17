<%-- 
    Document   : feedback.sjp
    Created on : Jul 1, 2025, 8:38:17 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Feedback Form</title>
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
                max-width: 700px;
                margin: 40px auto;
                background: white;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }
            h2 {
                text-align: center;
                color: #0f3460;
            }
            label {
                font-weight: bold;
                color: #333;
            }
            select, input[type="number"], textarea {
                width: 100%;
                padding: 10px;
                margin-top: 8px;
                margin-bottom: 20px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }
            input[type="submit"] {
                background-color: #0f3460;
                color: white;
                padding: 12px 25px;
                border: none;
                border-radius: 6px;
                font-size: 16px;
                cursor: pointer;
                display: block;
                margin: 0 auto;
            }
            input[type="submit"]:hover {
                background-color: #1a73e8;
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
            .star-rating {
                direction: rtl;
                display: inline-flex;
                justify-content: center;
                font-size: 25px;
            }
            .star-rating input[type="radio"] {
                display: none;
            }
            .star-rating label {
                color: #ccc;
                cursor: pointer;
                padding: 0 5px;
                transition: color 0.2s;
            }
            .star-rating input[type="radio"]:checked ~ label,
            .star-rating label:hover,
            .star-rating label:hover ~ label {
                color: gold;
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
            <%
                String email = (String) session.getAttribute("email");
                String userType = (String) session.getAttribute("user_type");
                if (email == null || !"Resident".equals(userType)) {
                    response.sendRedirect("login.jsp");
                }
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                int userId = 0;
                try {
                   con = com.util.DBConnection.getConnection();
                    stmt = con.createStatement();
                    String userSql = "SELECT user_id FROM users WHERE email='" + email + "'";
                    rs = stmt.executeQuery(userSql);
                    if (rs.next()) {
                        userId = rs.getInt("user_id");
                    }
                    rs.close();
            %>
            <h2>Submit Feedback for Resolved Complaints</h2>
            <form method="post">
                <label>Select Resolved Complaint:</label>
                <select name="complaint_id" required>
                    <option value="">-- Select --</option>
                    <%
                        String complaintSql = "SELECT c.complaint_id, c.landmark, c.place, c.district, c.complaint_date FROM complaints c LEFT JOIN feedback f ON c.complaint_id = f.complaint_id WHERE c.user_id = " + userId + " AND c.status = 'Resolved' AND f.feedback_id IS NULL";
                        rs = stmt.executeQuery(complaintSql);
                        while (rs.next()) {
                    %>
                    <option value="<%= rs.getInt("complaint_id") %>">
                        <%= rs.getString("landmark") %>, <%= rs.getString("place") %>, <%= rs.getString("district") %> on <%= rs.getString("complaint_date") %>
                    </option>
                    <%
                        }
                        rs.close();
                    %>
                </select><br><br>
                <label>Rating:</label>
                    <div class="star-rating">
                        <%-- Reverse order to enable proper left-to-right selection --%>
                        <input type="radio" id="star5" name="rating" value="5" required><label for="star5" title="5 stars">★</label>
                        <input type="radio" id="star4" name="rating" value="4"><label for="star4" title="4 stars">★</label>
                        <input type="radio" id="star3" name="rating" value="3"><label for="star3" title="3 stars">★</label>
                        <input type="radio" id="star2" name="rating" value="2"><label for="star2" title="2 stars">★</label>
                        <input type="radio" id="star1" name="rating" value="1"><label for="star1" title="1 star">★</label>
                    </div>
                    <br><br>
                <label>Comments:</label><br>
                <textarea name="comments" rows="5" cols="50" required></textarea><br><br>
                <input type="submit" name="submit" value="Submit Feedback">
            </form>
            <%
                if (request.getParameter("submit") != null) {
                    int complaintId = Integer.parseInt(request.getParameter("complaint_id"));
                    int rating = Integer.parseInt(request.getParameter("rating"));
                    String comments = request.getParameter("comments");
                    String insertSql = "INSERT INTO feedback (complaint_id, user_id, rating, comments) VALUES (" + complaintId + ", " + userId + ", " + rating + ", '" + comments + "')";
                    int row = stmt.executeUpdate(insertSql);
                    if (row > 0) {
                        out.println("<p style='color:green;'>Thank you! Your feedback has been recorded.</p>");
                    }
                }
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
