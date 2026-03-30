<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employer Registration</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    body {
        
        background: url("Bg_image.jpg") no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .register-box {
        background-color: #ffffff;
        width: 300px;            /* reduced width */
        padding: 10px 15px;      /* compact padding */
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        border-top: 3px solid #388e3c;
    }

    .register-box h2 {
        text-align: center;
        margin-bottom: 8px;      /* less spacing */
        color: #1b5e20;
        font-size: 16px;         /* smaller heading */
    }

    label {
        display: block;
        margin-bottom: 2px;
        font-weight: 600;
        color: #333;
        font-size: 11px;         /* small font */
    }

    input, select {
        width: 100%;
        padding: 4px;            /* compact input box */
        margin-bottom: 6px;
        border-radius: 4px;
        border: 1px solid #ccc;
        font-size: 11px;
    }

    input[type="submit"] {
        background: #43a047;
        color: white;
        font-weight: bold;
        border: none;
        cursor: pointer;
        transition: 0.3s;
        padding: 5px;
        font-size: 11px;
        border-radius: 4px;
    }

    input[type="submit"]:hover {
        background: #2e7d32;
        transform: scale(1.02);
    }

    .extra-links {
        text-align: center;
        margin-top: 3px;
        font-size: 10px;
    }

    .extra-links a {
        color: #388e3c;
        text-decoration: none;
        font-weight: bold;
    }

    .extra-links a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="register-box">
    <h2>Employer Registration</h2>
    <form action="EmployerRegisterServlet" method="post">
        <label for="companyname">Company Name</label>
        <input type="text" name="companyname" placeholder="Company name" required>

        <label for="username">UserName</label>
        <input type="text" name="username" placeholder="Username" required>

        <label for="password">Password</label>
        <input type="password" name="password" placeholder="Password" required>

        <label for="address">Company Address</label>
        <input type="text" name="address" placeholder="Address" required>

        <label for="phone">Contact Number</label>
        <input type="text" name="phone" placeholder="Phone" required>

        <label for="industry">Industry Type</label>
        <select name="industry" required>
            <option value="">Select Industry</option>
            <option value="IT">IT</option>
            <option value="Finance">Finance</option>
            <option value="Manufacturing">Manufacturing</option>
            <option value="Education">Education</option>
            <option value="Healthcare">Healthcare</option>
            <option value="Other">Other</option>
        </select>

        <input type="submit" value="Register">
    </form>

    <div class="extra-links">
        Already have an account? <a href="employer_login.jsp">Login</a>
    </div>
</div>

</body>
</html>
