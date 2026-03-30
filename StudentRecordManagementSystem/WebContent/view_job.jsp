<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Posted Jobs</title>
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
        align-items: flex-start; /* 🔼 moved slightly down */
        min-height: 100vh;
        padding-top: 60px; /* 🔼 added extra top space */
    }

    .job-container {
        width: 650px;
        background-color: #fff;
        border-radius: 8px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        padding: 20px 25px;
        border-top: 5px solid #009688;
    }

    h2 {
        text-align: center;
        margin-bottom: 15px;
        color: #004d40;
        font-size: 20px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 5px;
    }

    th, td {
        padding: 6px;
        text-align: left;
        border-bottom: 1px solid #ddd;
        font-size: 13px;
    }

    th {
        background-color: #009688;
        color: #fff;
    }

    tr:hover {
        background-color: #f1f1f1;
    }

    .btn {
        padding: 4px 10px;
        border: none;
        border-radius: 4px;
        font-weight: 600;
        cursor: pointer;
        text-decoration: none;
        transition: 0.3s;
        font-size: 12px;
    }

    .edit-btn {
        background-color: #4caf50;
        color: white;
    }

    .edit-btn:hover {
        background-color: #43a047;
        transform: scale(1.03);
    }

    .delete-btn {
        background-color: #e53935;
        color: white;
    }

    .delete-btn:hover {
        background-color: #c62828;
        transform: scale(1.03);
    }

    .no-jobs {
        text-align: center;
        color: #b71c1c;
        font-size: 15px;
        font-weight: bold;
        margin-top: 15px;
    }
</style>
</head>
<body>

<div class="job-container">
<%@ page import="java.sql.*" %>

<h2>All Posted Jobs</h2>

<table border="1" cellpadding="10" cellspacing="0">
<tr>
    <th>Title</th>
    <th>Description</th>
    <th>Location</th>
    <th>Salary</th>
    <th>Skills</th>
    <th>Experience</th>
    <th>JobType</th>
    <th colspan="2"><center>Action</center></th>
    </tr>
<%
String url="jdbc:mysql://localhost:3306/suni";
String user="root";
String pwd="root";
Connection con=null;

try {
	Class.forName("com.mysql.jdbc.Driver");
    con = DriverManager.getConnection(url, user, pwd);
    PreparedStatement ps = con.prepareStatement("SELECT * FROM postedjob");
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
%>

<tr>

    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getString("location") %></td>
    <td><%= rs.getString("salary") %></td>
    <td><%= rs.getString("skills") %></td>
    <td><%= rs.getString("experience") %></td>
    <td><%= rs.getString("jobtype") %></td>

   <td>
        <a href="edit_job.jsp?id=<%= rs.getInt("id") %>" class="btn edit-btn">Edit</a>
    </td>
    <td>
        <a href="delete.jsp?id=<%= rs.getInt("id") %>" class="btn delete-btn">Delete</a>
    </td>
</tr>

<%
    }
    con.close();

} catch (Exception e) { out.println(e); }
%>
</table>



</body>
</html>

