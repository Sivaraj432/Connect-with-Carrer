<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    body {
        background: linear-gradient(to right, #e8f5e9, #ffffff);
        display: flex;
        justify-content: center;
        align-items: flex-start; 
        min-height: 70vh; 
        padding-top: 40px; 
    }

    .forget-box {
        background-color: #ffffff;
        width: 90%;
        max-width: 330px; 
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        border-top: 5px solid #009688;
    }

    .forget-box h2 {
        text-align: center;
        margin-bottom: 12px;
        color: #004d40;
        font-size: 19px;
    }

    label {
        display: block;
        margin-bottom: 5px;
        font-weight: 600;
        color: #333;
        font-size: 13px;
    }

    input {
        width: 100%;
        padding: 7px;
        margin-bottom: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 13px;
    }

    input[type="submit"] {
        background: #009688;
        color: white;
        font-weight: bold;
        border: none;
        cursor: pointer;
        transition: 0.3s;
        padding: 8px;
        font-size: 13.5px;
        border-radius: 6px;
    }

    input[type="submit"]:hover {
        background: #00796b;
        transform: scale(1.03);
    }

    p {
        text-align: center;
        margin-top: 7px;
        font-size: 13px;
    }

    a {
        color: #009688;
        text-decoration: none;
        font-weight: 600;
    }

    a:hover {
        text-decoration: underline;
    }

    @media (max-width: 480px) {
        .forget-box {
            width: 95%;
            padding: 16px;
        }
        .forget-box h2 {
            font-size: 18px;
        }
    }
</style>
</head>
<body>

<div class="forget-box">
    <h2>Forgot Password</h2>

    <form action="ForgotPasswordServlet" method="post">
    <label>UserName</label>
    <input type="text" name="username" required>

    <label>New Password</label>
    <input type="password" name="newpass" required>

    <label>Confirm Password</label>
    <input type="password" name="confirmpass" required>

    <input type="submit" value="Reset Password">
</form>
    

    <p>Remembered your password? <a href="jobseeker_login.jsp">Login here</a></p>
</div>

</body>
</html>
