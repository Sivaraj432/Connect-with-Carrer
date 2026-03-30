<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Password Change</title>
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
        align-items: flex-start; /* 🔽 Box top la move aagum */
        min-height: 70vh; /* 🔽 Height reduce panniyachu */
        padding-top: 40px; /* 🔽 Controlled top spacing */
    }

    .change-box {
        background-color: #ffffff;
        width: 90%;
        max-width: 330px; /* 🔽 Box konjam small */
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        border-top: 5px solid #009688;
    }

    .change-box h2 {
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

    .message {
        text-align: center;
        color: red;
        margin-bottom: 8px;
        font-size: 13px;
    }

    @media (max-width: 480px) {
        .change-box {
            width: 95%;
            padding: 16px;
        }
        .change-box h2 {
            font-size: 18px;
        }
    }
</style>
</head>
<body>

<div class="change-box">
    <h2>Change Password</h2>

    <form action="ChangePasswordServlet" method="post">
        <label for="email">Registered Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label for="oldpass">Old Password</label>
        <input type="password" name="oldpass" placeholder="Enter old password" required>

        <label for="newpass">New Password</label>
        <input type="password" name="newpass" placeholder="Enter new password" required>

        <label for="confirmpass">Confirm Password</label>
        <input type="password" name="confirmpass" placeholder="Confirm new password" required>

        <input type="submit" value="Update Password">
    </form>
</div>

</body>
</html>
