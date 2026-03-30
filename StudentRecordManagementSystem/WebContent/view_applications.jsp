<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Applications</title>
<style>
body {
    font-family: "Poppins", sans-serif;
    background: linear-gradient(135deg,#00bfa5,#80deea);
    padding: 30px;
}
h2 {
    text-align: center;
    color: #00796b;
    margin-bottom: 20px;
}
table {
    width: 100%;
    max-width: 900px;
    margin: auto;
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}
th, td {
    padding: 10px;
    text-align: left;
    border-bottom: 1px solid #ddd;
    font-size: 14px;
    color: #333;
}
th {
    background: #009688;
    color: #fff;
}
tr:nth-child(even) {
    background: #f9f9f9;
}
tr:hover {
    background: #e0f2f1;
}
</style>
</head>
<body>

<h2>All Job Applications</h2>

<table>
<tr>
    <th>Full Name</th>
    <th>Email</th>
    <th>Job Title</th>
    <th>Cover Letter</th>
    <th>Phone</th>
</tr>

<%
    String url = "jdbc:mysql://localhost:3306/suni";
    String user = "root";
    String pwd = "root";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pwd);

        String sql = "SELECT fullname, email, jobtitle, coverletter, phone FROM application";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
            String fullname = rs.getString("fullname");
            String email = rs.getString("email");
            String jobtitle = rs.getString("jobtitle");
            String coverletter = rs.getString("coverletter");
            String phone = rs.getString("phone");
%>
<tr>
    <td><%= (fullname != null ? fullname : "") %></td>
    <td><%= (email != null ? email : "") %></td>
    <td><%= (jobtitle != null ? jobtitle : "") %></td>
    <td><%= (coverletter != null ? coverletter : "") %></td>
    <td><%= (phone != null ? phone : "") %></td>
</tr>
<%
        }
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>

</table>
</body>
</html>