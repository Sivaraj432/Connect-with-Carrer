<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post New Job</title>
<style>
body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(to right, #e8f5e9, #ffffff);
    display: flex;
    justify-content: center;
    align-items: flex-start; /* 🔽 content top side */
    height: 60vh; /* 🔽 further reduced height */
    padding-top: 25px; /* 🔽 small space at top */
}

.job-box {
    background-color: white;
    width: 310px; /* 🔽 reduced width */
    padding: 14px 18px; /* 🔽 smaller padding */
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    border-top: 4px solid #009688;
}

.job-box h2 {
    text-align: center;
    color: #004d40;
    font-size: 17px; /* 🔽 smaller heading */
    margin-bottom: 8px;
}

input, textarea, select {
    width: 100%;
    padding: 6px; /* 🔽 smaller field height */
    margin-bottom: 8px; /* 🔽 less gap */
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 12px; /* 🔽 compact text */
}

textarea {
    resize: none;
    height: 45px; /* 🔽 small text area */
}

input[type=submit] {
    background-color: #009688;
    color: white;
    border: none;
    padding: 7px; /* 🔽 small button */
    cursor: pointer;
    border-radius: 5px;
    font-size: 12.5px;
    font-weight: 600;
    transition: 0.3s;
}

input[type=submit]:hover {
    background-color: #00796b;
    transform: scale(1.02);
}
</style>
</head>
<body>
<div class="job-box">
    <h2>Edit Job</h2>
    <form action="UpdateServlet" method="post">
       
        <input type="text" name ="id" placeholder="Jobid" required>
        <input type="text" name="title" placeholder="Job Title" required>
        <textarea name="description" placeholder="Job Description" required></textarea>
        <input type="text" name="location" placeholder="Location" required>
        <input type="text" name="salary" placeholder="Salary (optional)">
        <input type="text" name="skills" placeholder="Skills Required" required>

        <select name="experience">
            <option value="Fresher">Fresher</option>
            <option value="1-2 Years">1-2 Years</option>
            <option value="3-5 Years">3-5 Years</option>
            <option value="5+ Years">5+ Years</option>
        </select>

        <select name="jobtype">
            <option value="Full Time">Full Time</option>
            <option value="Part Time">Part Time</option>
            <option value="Internship">Internship</option>
        </select>

        <input type="submit" value="Edit Job">
    </form>
</div>
</body>
</html>
