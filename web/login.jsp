<%-- 
    Document   : login.jsp
    Created on : Jul 1, 2025, 5:20:55 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Form</title>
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
            }
            .menu a {
                margin: 0 15px;
                text-decoration: none;
                color: #2D3436;
                font-weight: bold;
            }
            .main {
                padding: 50px;
            }
            h2 {
                text-align: center;
                color: #0f3460;
            }
            table {
                background-color: #ffffff;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0px 0px 10px #ccc;
                margin: auto;
            }
            td {
                padding: 10px;
            }
            input[type="text"], input[type="password"] {
                padding: 5px;
                width: 200px;
            }
            input[type="submit"] {
                background-color: #F4C430;
                border: none;
                color: #2D3436;
                font-weight: bold;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #e1b420;
            }
            .success {
                color: green;
            }
            .error {
                color: red;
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
            function toggleLoginDropdown(event) {
                event.preventDefault();
                const dropdown = document.getElementById("loginDropdown");
                dropdown.style.display = dropdown.style.display === "block" ? "none" : "block";

                document.addEventListener("click", function (e) {
                    if (!event.target.closest(".dropdown")) {
                        dropdown.style.display = "none";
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
            <a href="index.html">Home</a>
            <div class="dropdown" style="display: inline-block; position: relative;">
                <a href="#" onclick="toggleLoginDropdown(event)">Login ▼</a>
                    <div id="loginDropdown" class="dropdown-content" style="display:none; position:absolute; background-color:white; border:1px solid #ccc; box-shadow: 0 2px 8px rgba(0,0,0,0.2); z-index:1000; min-width:150px; text-align:left;">
                        <a href="adminlogin.jsp" style="display:block; padding:10px; color:#2D3436; text-decoration:none;">Admin</a>
                        <a href="login.jsp" style="display:block; padding:10px; color:#2D3436; text-decoration:none;">SEB/Resident</a>
                    </div>
            </div>
            <a href="register.jsp">Register</a>
        </div>  
        <div class="main">
            <form method="post">
                <table>
                    <tr>
                        <td colspan="2" style="text-align:center;"><h2>User Login</h2></td>
                    </tr>
                    <tr>
                        <td>Email:</td>
                        <td><input type="text" name="email" required></td>
                    </tr>
                    <tr>
                        <td>Password:</td>
                        <td><input type="password" name="password" required></td>
                    </tr>
                    <tr>
                        <td colspan="2" style="text-align:center;">
                            <input type="submit" name="login" value="Login">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
        <%
            
            Connection con=null;
            Statement stmt=null;
            ResultSet rs=null;
            if(request.getParameter("login") != null){
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                try{
                   con = com.util.DBConnection.getConnection();
                    stmt=con.createStatement();
                    String sql="select * from users where email='"+email+"' and password='"+password+"'";
                    rs=stmt.executeQuery(sql);
                    if(rs.next()) {
                        session.setAttribute("email", email);
                        session.setAttribute("user_type", rs.getString("user_type"));
                        response.sendRedirect("dashboard.jsp");
                    } else {
                        out.println("<p style='color:red;'>Invalid email or password</p>");
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                }
            }
        %>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
