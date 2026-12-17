<%-- 
    Document   : dashboard.jsp
    Created on : Jul 1, 2025, 5:32:41 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String email = (String) session.getAttribute("email");
    String userType = (String) session.getAttribute("user_type");
    if(email == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Dashboard</title>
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
            .main {
                padding: 30px;
                text-align: center;
            }
            ul {
                list-style-type: none;
                padding: 0;
                margin: 20px 0;
            }
            ul li {
                margin: 10px 0;
            }
            ul li a {
                text-decoration: none;
                color: #0f3460;
                font-weight: bold;
                font-size: 16px;
            }
            ul li a:hover {
                color: #1a5276;
            }
            .card-container {
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 20px;
                margin-top: 30px;
            }
            .card {
                background-color: white;
                width: 250px;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                transition: 0.3s;
            }
            .card:hover {
                transform: translateY(-5px);
            }
            .card a {
                text-decoration: none;
                color: #0f3460;
                font-weight: bold;
                font-size: 16px;
                display: block;
            }
            .card a:hover {
                color: #1a5276;
            }
            input[type="submit"] {
                padding: 8px 16px;
                background-color: #0f3460;
                color: white;
                border: none;
                cursor: pointer;
                border-radius: 4px;
                margin-top: 20px;
            }
            input[type="submit"]:hover {
                background-color: #1a5276;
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
    </head>
    <body>
        <div class="header">
            <h1>Street Light Management System</h1>
        </div>
        <div class="menu">
            Dashboard
        </div>
        <div class="main">
            <h2>Welcome, <%= email %>!</h2>
            <p>You are logged in as: <strong><%= userType %></strong></p>
            <div class="card-container">
                <%
                    if(userType.equals("Resident")) {
                %>
                <div class="card"><a href="complaint_form.jsp">Lodge Complaint</a></div>
                <div class="card"><a href="view_complaints.jsp">View My Complaints</a></div>
                <div class="card"><a href="feedback.jsp">Feedback</a></div>
                <%
                    } else if(userType.equals("Admin")) {
                %>
                <div class="card"><a href="view_all_complaints.jsp">View All Complaints</a></div>
                <div class="card"><a href="assign_complaints.jsp">Assign Complaints</a></div>
                <div class="card"><a href="view_all_feedback.jsp">View All Feedback</a></div>
                <div class="card"><a href="reports.jsp">Reports</a></div>
                <%
                    } else if(userType.equals("SEB")) {
                %>
                <div class="card"><a href="maintenance_tasks.jsp">View Maintenance Tasks</a></div>
                <div class="card"><a href="view_feedbacks.jsp">View All Feedback</a></div>
            <%
                }
            %>
            </div>
            <form action="logout.jsp" method="post">
                <input type="submit" value="Logout">
            </form>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
