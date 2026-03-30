<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Seeker Login</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Arial, sans-serif;
    }

    body {
        background: linear-gradient(135deg, #e0f7fa, #ffffff);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .login-box {
        background-color: #ffffff;
        width: 380px;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        border-top: 6px solid #009688;
    }

    .login-box h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #004d40;
        font-size: 26px;
    }

    label {
        display: block;
        margin-bottom: 6px;
        font-weight: 600;
        color: #333;
    }

    input {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
    }

    input[type="submit"] {
        background: #009688;
        color: white;
        font-weight: bold;
        border: none;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: #004d40;
        transform: scale(1.03);
    }

    .extra-links {
        text-align: center;
        margin-top: 10px;
        font-size: 14px;
    }

    .extra-links a {
        color: #009688;
        text-decoration: none;
        font-weight: bold;
    }

    .extra-links a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="login-box">
    <h2>Login Form</h2>
    <form action="JobseekerLoginServlet" method="post">
    <label>UserName</label>
    <input type="text" name="username" placeholder="Enter your username" required>

    <label>Password</label>
    <input type="password" name="password" placeholder="Enter your password" required>

    <input type="submit" value="Login">
</form>
    

    <div class="extra-links">
        <p>Forgot your password? <a href="forget_password.jsp">Forget Password</a></p>
        <p>Don't have an account? <a href="jonseeker_register.jsp">Register Now</a></p>
    </div>
</div>

</body>
</html>