<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Job</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f6f9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .delete-box {
        background: #fff;
        width: 330px;
        padding: 25px 20px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    .title {
        font-size: 20px;
        font-weight: bold;
        margin-bottom: 15px;
        color: #333;
    }

    input[type="text"] {
        width: 90%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-bottom: 20px;
        font-size: 14px;
    }

    .btn {
        display: inline-block;
        width: 42%;
        padding: 10px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
        transition: 0.2s;
        border: none;
        cursor: pointer;
    }

    .delete-btn {
        background: #ff3b3b;
        color: white;
        margin-right: 6px;
    }

    .delete-btn:hover {
        background: #d80000;
    }

    .cancel-btn {
        background: #dcdcdc;
        color: black;
    }

    .cancel-btn:hover {
        background: #b5b5b5;
    }
</style>

<div class="delete-box">
    <div class="title">Delete Job Posting</div>

    <form action="DeleteServlet" method="post">

        <input type="text" name="id" placeholder="Job ID">

        <div style="margin-top: 10px;">
            <button type="submit" class="btn delete-btn">Delete</button>
            <a href="view_job.jsp" class="btn cancel-btn">Cancel</a>
        </div>

    </form>
</div>

</body>
</html>
