<%-- 
    Document   : register.jsp
    Created on : Jul 1, 2025, 4:42:21 PM
    Author     : dhany
--%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registration Form</title>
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
                padding: 20px;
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
            input, select, textarea {
                padding: 8px;
                width: 300px;
                margin-bottom: 10px;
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
            .error-msg {
                color: red;
                font-size: 13px;
            }
            input.error, select.error, textarea.error {
                border: 2px solid red;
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
            function validateForm() {
                let isValid = true;
                document.querySelectorAll(".error-msg").forEach(e => e.innerText = "");
                document.querySelectorAll("input, select, textarea").forEach(e => e.classList.remove("error"));
                const name = document.getElementById("name");
                const email = document.getElementById("email");
                const password = document.getElementById("password");
                const userType = document.getElementsByName("user_type")[0];
                const contact = document.getElementById("contact_number");
                const address = document.getElementById("address");
                const nameRegex = /^[A-Za-z\s]+$/;
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                const contactRegex = /^[0-9]{10}$/;
                if (!name.value.trim() || !nameRegex.test(name.value)) {
                    document.getElementById("nameError").innerText = "Enter a valid name (letters and spaces only)";
                    name.classList.add("error");
                    isValid = false;
                }
                if (!emailRegex.test(email.value.trim())) {
                    document.getElementById("emailError").innerText = "Enter a valid email";
                    email.classList.add("error");
                    isValid = false;
                }
                if (password.value.length < 6) {
                    document.getElementById("passwordError").innerText = "Password must be at least 6 characters";
                    password.classList.add("error");
                    isValid = false;
                }
                if (!userType.value) {
                    document.getElementById("userTypeError").innerText = "Select a user type";
                    userType.classList.add("error");
                    isValid = false;
                }
                if (!contactRegex.test(contact.value.trim())) {
                    document.getElementById("contactError").innerText = "Enter a valid 10-digit number";
                    contact.classList.add("error");
                    isValid = false;
                }
                if (!address.value.trim()) {
                    document.getElementById("addressError").innerText = "Address cannot be empty";
                    address.classList.add("error");
                    isValid = false;
                }
                return isValid;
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
            <form method="post" id="regForm" name="regForm" onsubmit="return validateForm();">
                <table>
                    <tr><td colspan="2" style="text-align:center;"><h2>User Registration</h2></td></tr>
                    <tr>
                        <td>Name:</td>
                        <td>
                            <input type="text" name="name" id="name" required>
                            <br><span id="nameError" class="error-msg"></span>
                        </td>
                    </tr>
                    <tr>
                        <td>Email:</td>
                        <td>
                            <input type="email" name="email" id="email" required>
                            <br><span id="nameError" class="error-msg"></span>
                        </td>
                    </tr>
                    <tr>
                        <td>Password:</td>
                        <td>
                            <input type="password" name="password" id="password" required>
                            <br><span id="passwordError" class="error-msg"></span>
                        </td>
                    </tr>
                    <tr>
                        <td>User Type:</td>
                        <td>
                            <select name="user_type" id="user_type" required>
                                <option value="">Select user type</option>
                                <option value="Admin">Admin</option>
                                <option value="SEB">SEB</option>
                                <option value="Resident">Resident</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Contact Number:</td>
                        <td>
                            <input type="text" name="contact_number" id="contact_number" required>
                            <br><span id="contactError" class="error-msg"></span>
                        </td>
                    </tr>
                    <tr>
                        <td>Address:</td>
                        <td>
                            <textarea name="address" id="address" rows="3"></textarea>
                            <br><span id="addressError" class="error-msg"></span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" style="text-align: center;">
                            <input type="submit" name="register" value="Register">
                        </td>
                    </tr>
                </table>
            </form>
            <%
                Connection con=null;
                Statement stmt=null;
                ResultSet rs=null;
                if (request.getParameter("register") != null) {
                    String name = request.getParameter("name");
                    String email = request.getParameter("email");
                    String password = request.getParameter("password");
                    String userType = request.getParameter("user_type");
                    String contact = request.getParameter("contact_number");
                    String address = request.getParameter("address");
                    try{
                        con = com.util.DBConnection.getConnection();
                        stmt=con.createStatement();
                        if(name!=null && email!=null && password!=null && userType!=null && contact!=null && address!=null){
                            String sql="insert into users (name, email, password, user_type, contact_number, address) values('"+name+"','"+email+"','"+password+"','"+userType+"','"+contact+"','"+address+"')";
                            int rows = stmt.executeUpdate(sql);
                            if (rows > 0) {
                                out.println("<p style='color:green;'>Registered successfully! <a href='login.jsp'>Login here</a></p>");
                            } 
                        }
                        con.close();
                    }catch(SQLException e){
                        e.printStackTrace();
                        out.println("<p style='color:red;'>Database error: " + e.getMessage() + "</p>");
                    }
                }
            %>
        </div>
        <footer>
            &copy; 2025 Street Light Management System | Developed by Dhanya Raju
        </footer>
    </body>
</html>
