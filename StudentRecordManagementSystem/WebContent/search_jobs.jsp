<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Job</title>
</head>
  <body>
  <center><h3 style=color:#008080>Search Job</h3></center>
  <form action="view_jobs.jsp" method="get" style="text-align:center; margin-top:20px;">
    <input type="text" name="title" placeholder="Search job title..." required 
           style="padding:10px; width:300px; border:1px solid #aaa; border-radius:5px;">
    <button type="submit" 
            style="padding:10px 20px; border:none; background:#009688; color:white; border-radius:5px;">
        Search
    </button>
</form>
    </body>
</html>
