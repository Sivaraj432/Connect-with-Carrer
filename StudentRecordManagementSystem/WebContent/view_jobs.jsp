<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Posted Jobs</title>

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
        padding-top: 60px;
    }

    .job-container {
        width: 900px;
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
        font-size: 22px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
    }

    th, td {
        padding: 10px;
        border-bottom: 1px solid #ddd;
        font-size: 14px;
        text-align: left;
    }

    th {
        background-color: #009688;
        color: #fff;
    }

    tr:hover {
        background-color: #f1f1f1;
    }

    .btn {
        padding: 6px 12px;
        border-radius: 5px;
        color: white;
        background-color: #009688;
        text-decoration: none;
        font-size: 13px;
        font-weight: 600;
        transition: 0.3s;
    }

    .btn:hover {
        background-color: #00796b;
        transform: scale(1.05);
    }
</style>

</head>
<body>

<div class="job-container">

<h2>All Posted Jobs</h2>

<table>
    <tr>
        <th>Title</th>
        <th>Description</th>
        <th>Location</th>
        <th>Salary</th>
        <th>Skills</th>
        <th>Experience</th>
        <th>JobType</th>
        <th>Action</th>
    </tr>

<%
String url="jdbc:mysql://localhost:3306/suni";
String user="root";
String pwd="root";

try {
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pwd);

    PreparedStatement ps = con.prepareStatement(
    	    "SELECT * FROM postedjob "
    	);

    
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

        <!-- ⭐ ACTION COLUMN (Apply Button) -->
        <td>
            <a href="apply_job.jsp" class="btn">Apply</a>
        </td>
    </tr>

<%
    }
    con.close();
} catch(Exception e) {
    out.println(e);
}
%>

</table>

</div>

</body>
</html>
