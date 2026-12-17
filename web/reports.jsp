<%-- 
    Document   : reports
    Created on : Jul 14, 2025, 10:22:28 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reports</title>
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
                background-color: white;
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
            .chart-container { 
                width: 90%; 
                margin: auto; 
                padding: 30px; 
                background: white; 
                border-radius: 10px; 
                box-shadow: 0 0 10px #ccc; 
            }
            canvas { 
                max-width: 100%; 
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
            <div class="chart-container">
                <h3>Status-wise Complaints</h3>
                <canvas id="barChart"></canvas>
            </div>
            <div class="chart-container">
                <h3>Monthly Complaint Trend</h3>
                <canvas id="lineChart"></canvas>
            </div>
            <%
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                int pending = 0, resolved = 0, assigned = 0;
                StringBuilder monthLabels = new StringBuilder("[");
                StringBuilder monthCounts = new StringBuilder("[");
                try {
                    con = com.util.DBConnection.getConnection();
                    stmt = con.createStatement();
                    // 1. Bar Chart - Status Count
                    rs = stmt.executeQuery("SELECT status, COUNT(*) AS count FROM complaints GROUP BY status");
                    while (rs.next()) {
                        String status = rs.getString("status");
                        int count = rs.getInt("count");
                        if ("Pending".equals(status)) pending = count;
                        else if ("Resolved".equals(status)) resolved = count;
                        else if ("Assigned".equals(status)) assigned = count;
                    }
                    rs.close();

                    // 2. Line Chart - Monthly Trend
                    rs = stmt.executeQuery("SELECT DATE_FORMAT(complaint_date, '%b') AS month, COUNT(*) AS count FROM complaints GROUP BY DATE_FORMAT(complaint_date, '%b'), MONTH(complaint_date) ORDER BY MONTH(complaint_date)");
                    while (rs.next()) {
                        monthLabels.append("\"").append(rs.getString("month")).append("\",");
                        monthCounts.append(rs.getInt("count")).append(",");
                    }
                    if (monthLabels.charAt(monthLabels.length() - 1) == ',') {
                        monthLabels.setLength(monthLabels.length() - 1);
                        monthCounts.setLength(monthCounts.length() - 1);
                    }
                    monthLabels.append("]");
                    monthCounts.append("]");
                    stmt.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
                }
            %>
            <script>
                // Bar Chart - Status
                new Chart(document.getElementById("barChart"), {
                    type: 'bar',
                    data: {
                        labels: ["Pending", "Assigned", "Resolved"],
                        datasets: [{
                            label: "Number of Complaints",
                            data: [<%=pending%>, <%=assigned%>, <%=resolved%>],
                            backgroundColor: ["#ff6b6b", "#f4c430", "#28a745"]
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            legend: { display: false },
                            title: { display: true, text: 'Complaints by Status' }
                        }
                    }
                });

                // Line Chart - Monthly Trend
                new Chart(document.getElementById("lineChart"), {
                    type: 'line',
                    data: {
                        labels: <%=monthLabels.toString()%>,
                        datasets: [{
                            label: 'Monthly Complaints',
                            data: <%=monthCounts.toString()%>,
                            fill: false,
                            borderColor: 'rgb(75, 192, 192)',
                            tension: 0.3
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            title: { display: true, text: 'Complaint Trends Over Months' }
                        }
                    }
                });
            </script>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
