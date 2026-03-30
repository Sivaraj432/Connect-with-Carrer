<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Management System</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    /* Header */
    header {
        background-color: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(5px);
        width: 100%;
        padding: 20px 0;
        text-align: center;
        color: white;
        font-size: 32px;
        font-weight: 600;
        letter-spacing: 1px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        text-transform: uppercase;
    }

    /* Navigation */
    nav {
        width: 120%;
        background-color: rgba(255, 255, 255, 0.1);
        text-align: center;
        padding: 15px 0;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    nav a {
        text-decoration: none;
        color: white;
        background: linear-gradient(135deg, #8E2DE2, #4A00E0);
        padding: 12px 25px;
        margin: 0 10px;
        border-radius: 8px;
        font-weight: 600;
        display: inline-block;
        transition: 0.3s;
        box-shadow: 0px 3px 10px rgba(0,0,0,0.3);
    }

    nav a:hover {
        background: white;
        color: #4A00E0;
        transform: scale(1.08);
        box-shadow: 0 4px 15px rgba(0,0,0,0.4);
    }

    /* Container */
    .container {
        background: white;
        margin: 60px auto;
        border-radius: 15px;
        box-shadow: 0px 4px 20px rgba(0,0,0,0.3);
        width: 90%;
        max-width: 900px;
        padding: 40px;
        text-align: center;
        animation: fadeIn 1s ease;
        flex-grow: 1;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(30px);}
        to {opacity: 1; transform: translateY(0);}
    }

    h2 {
        color: #4A00E0;
        margin-bottom: 10px;
    }

    p.description {
        text-align: justify;
        line-height: 1.8;
        font-size: 16px;
        color: #444;
        max-width: 800px;
        margin: 20px auto;
    }

    /* Footer */
    .footer {
        width: 100%;
        background: linear-gradient(135deg, #4A00E0, #8E2DE2);
        color: white;
        text-align: center;
        padding: 15px 0;
        font-size: 14px;
        position: fixed;
        bottom: 0;
        left: 0;
        box-shadow: 0 -3px 10px rgba(0,0,0,0.3);
        letter-spacing: 0.5px;
    }
</style>
</head>
<body>

    <header>
       ONLINE JOB PORTAL
    </header>

    <nav>
         <a href="index.jsp">Home</a>
        <a href="search_jobs.jsp">Search Jobs</a>
        <a href="view_jobs.jsp">View Jobs</a>
        <a href="apply_job.jsp">Apply Job</a>
        <a href="jobseeker_login.jsp">Logout</a>
    </nav>

    <div class="container">
        <h2>Welcome to Your Dream Job</h2>
        <p class="description">
            Online Job Portal is a web-based platform that connects job seekers and employers.
            The main purpose of this portal is to help job seekers find suitable job opportunities based on their skills, education, and experience, while allowing employers to post job openings and hire qualified candidates easily.
            The portal is developed using technologies like JSP, HTML, and CSS for the frontend, and Java Servlets and MySQL for the backend.
            It streamlines the entire recruitment process by making job searching and hiring faster, easier, and more efficient for both parties.
        </p>
    </div>

    <div class="footer">
        © 2025 Online Job Portal | Designed by Siva💜
    </div>

</body>
</html>
