<!DOCTYPE html>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
    <head>
        <title>Home</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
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
            .sub {
                background: url('images/streetlight.jpg') no-repeat center center/cover;
                height: 600px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                color: white;
                text-shadow: 1px 1px 5px #000;
            }
            .sub h1 {
                font-size: 48px;
                font-family: 'Segoe UI', sans-serif;
            }
            .sub p {
                font-size: 18px;
                margin-top: 10px;
                font-family: 'Segoe UI', sans-serif;
            }
            .btn {
                margin-top: 20px;
                padding: 12px 25px;
                background-color: #f4c430;
                color: #2d3436;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                text-decoration: none;
            }
            .steps {
                max-width: 1000px;
                margin: 40px auto;
                padding: 0 20px;
            }
            h2.section-title {
                text-align: center;
                margin-bottom: 30px;
                color: #0f3460;
            }
            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 25px;
            }
            .card {
                background: white;
                padding: 20px;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                text-align: center;
                width: 250px;
                height: 200px; 
                display: flex;
                flex-direction: column;
                justify-content: center;
            }
            .card i {
                font-size: 30px;
                color: #f4c430;
                margin-bottom: 10px;
            }
            .card-row {
                display: flex;
                justify-content: space-between;
                flex-wrap: wrap;
                gap: 20px;
                margin: 20px auto;
                max-width: 1000px;
              }

              .card-row.center {
                justify-content: center; 
              }
              .feedback-marquee {
                max-width: 1000px;
                margin: 40px auto;
                padding: 0 20px;
                background-color: #ffffff;
                border-radius: 10px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                text-align: center;
            }
            .feedback-marquee marquee {
                font-size: 18px;
                color: #2d3436;
                padding: 20px;
            }
            footer {
                background-color: #2c3e50;
                color: white;
                padding: 20px;
                text-align: center;
                font-size: 14px;
                margin-top: 50px;
            }
            .buttons {
                text-align: center;
                margin-top: 40px;
            }
            .buttons a {
                margin: 0 10px;
            }
            .star {
                color: #FFD700; 
                font-size: 18px;
                margin: 0 1px;
            }
            .star.grey {
                color: #ccc; 
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1>Street Light Management System</h1>
         </div>
        <section class="sub">
            <h1>Light Up the City Smarter</h1>
            <p>Track complaints, manage maintenance, and gather feedback efficiently</p>
            <a href="login.jsp" class="btn">Get Started</a>
        </section>
        <section class="feedback-marquee">
            <h2 class="section-title">What Residents Say</h2>
            <marquee behavior="scroll" direction="left" scrollamount="5">
                <%
                    Connection con = null;
                    Statement stmt = null;
                    ResultSet rs = null;
                    try {
                        con = com.util.DBConnection.getConnection();
                        stmt = con.createStatement();
                        rs = stmt.executeQuery("SELECT f.rating, f.comments, u.name FROM feedback f JOIN users u ON f.user_id = u.user_id ORDER BY f.feedback_date DESC LIMIT 5;");
                        while(rs.next()) {
                            String user = rs.getString("name");
                            int rating = rs.getInt("rating");
                            String text = rs.getString("comments");
                            out.print("<span style='margin-right: 50px;'>");
                            out.print("<strong>" + user + "</strong>: ");
                            for(int i = 1; i <= 5; i++) {
                                if(i <= rating) {
                                    out.print("<span class='star'>★</span>");
                                } 
                                else {
                                    out.print("<span class='star grey'>★</span>");
                                }
                            }
                            out.print(" - " + text + "</span>");
                        }
                    } catch(Exception e) {
                        out.print("<p style='color:red;'>Error loading feedback: " + e.getMessage() + "</p>");
                        e.printStackTrace();
                    } finally {
                        try { if(rs != null) rs.close(); } catch(Exception e) {}
                        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
                        try { if(con != null) con.close(); } catch(Exception e) {}
                    }
                %>
            </marquee>
        </section>
        <section class="steps">
            <h2 class="section-title">How It Works</h2>
            <div class="grid">
                <div class="card">
                    <i>📤</i>
                    <h3>1. Report</h3>
                    <p>Submit a complaint with location and issue details.</p>
                </div>
                <div class="card">
                    <i>⏳</i>
                    <h3>2. Track</h3>
                    <p>Get notified on progress and status of your complaint.</p>
                </div>
                <div class="card">
                    <i>✅</i>
                    <h3>3. Resolve</h3>
                    <p>Receive confirmation once the complaint is resolved.</p>
                </div>
            </div>
        </section>
        <div class="buttons">
            <a href="login.jsp" class="btn">Login</a>
            <a href="register.jsp" class="btn">Register</a>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
