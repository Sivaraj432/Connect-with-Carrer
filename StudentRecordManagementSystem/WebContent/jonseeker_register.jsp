<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Seeker Registration</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background: #eef7f6;
        display: flex;
        justify-content: center;
        padding: 80px 0; /* ⬆⬆ TOP HEIGHT INCREASED */
    }

    .register-box {
        background: #fff;
        width: 300px;
        padding: 10px 15px;
        border-radius: 8px;
        box-shadow: 0 1px 6px rgba(0,0,0,0.1);
        border-top: 3px solid #009688;
    }

    .register-box h2 {
        text-align: center;
        margin-bottom: 8px;
        color: #004d40;
        font-size: 16px;
    }

    label {
        display: block;
        margin-bottom: 2px;
        font-size: 12px;
        font-weight: 600;
    }

    input, textarea {
        width: 100%;
        padding: 4px;
        margin-bottom: 6px;
        border-radius: 4px;
        border: 1px solid #bbb;
        font-size: 12px;
    }

    textarea {
        height: 35px;
        resize: none;
    }

    input[type="submit"] {
        background: #009688;
        color: #fff;
        border: none;
        padding: 6px;
        font-size: 13px;
        border-radius: 4px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background: #00695c;
    }

    .login-link {
        text-align: center;
        font-size: 11px;
        margin-top: 4px;
    }

    .login-link a {
        color: #009688;
        text-decoration: none;
    }
</style>
</head>
<body>

<div class="register-box">
   <h2>Register</h2>

<form action="JobseekerRegisterServlet" method="post">

    <label>Full Name</label>
    <input type="text" name="fullname" required>

    <label>UserName</label>
    <input type="text" name="username" required>

    <label>Password</label>
    <input type="password" name="password" required>

    <label>Phone</label>
    <input type="text" name="phone" required>

    <label>Qualification</label>
    <input type="text" name="qualification" required>

    <label>Address</label>
    <textarea name="address"></textarea>

    <input type="submit" value="Register">
</form>

    <div class="login-link">
        Already registered? <a href="jobseeker_login.jsp">Login</a>
    </div>
</div>

</body>
</html>
