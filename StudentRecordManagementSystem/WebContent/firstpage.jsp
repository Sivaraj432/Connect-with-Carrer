<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Job Portal</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Poppins", sans-serif;
    }

    body {
        height: 100vh;
        background: url("https://images.unsplash.com/photo-1504384308090-c894fdcc538d") no-repeat center center/cover;
        overflow: hidden; /* Page zoom/scroll effects avoid */
    }

    /* DARK OVERLAY */
    .overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.45);
    }

    /* FIXED WELCOME BOX */
    .welcome-box {
        position: fixed;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%); /* Always center */
        width: 450px;
        padding: 35px;
        background: rgba(255, 255, 255, 0.92);
        border-radius: 18px;
        text-align: center;
        box-shadow: 0 10px 35px rgba(0,0,0,0.35);
        backdrop-filter: blur(4px);
    }

    .welcome-box h1 {
        font-size: 30px;
        color: #004d40;
        margin-bottom: 15px;
        font-weight: 700;
    }

    .welcome-box p {
        font-size: 15px;
        color: #333;
        line-height: 1.7;
        margin-bottom: 20px;
    }

    /* LOGIN BUTTON + DROPDOWN */
    .dropdown {
        position: relative;
        display: inline-block;
    }

    .dropbtn {
        background: #00695c;
        color: white;
        padding: 12px 22px;
        border: none;
        border-radius: 25px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .dropbtn:hover {
        background: #004d40;
        transform: scale(1.05);
    }

    .dropdown-content {
        display: none;
        position: absolute;
        top: 50px;
        left: 50%;
        transform: translateX(-50%);
        background: white;
        min-width: 180px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        overflow: hidden;
        animation: fadeIn 0.3s ease;
    }

    .dropdown-content a {
        display: block;
        padding: 12px 15px;
        text-decoration: none;
        color: #004d40;
        font-weight: 600;
    }

    .dropdown-content a:hover {
        background: #e0f2f1;
    }

    .dropdown:hover .dropdown-content {
        display: block;
    }

    /* Smooth dropdown animation */
    @keyframes fadeIn {
        from {opacity: 0; transform: translate(-50%, 10px);}
        to   {opacity: 1; transform: translate(-50%, 0);}
    }
</style>

</head>
<body>

<div class="overlay"></div>

<div class="welcome-box">
    <h1>Welcome to Online Job Portal</h1>
   
    <div class="dropdown">
        <button class="dropbtn">Login</button>
        <div class="dropdown-content">
            <a href="employer_register.jsp">EmployerRegister</a>
            <a href="jonseeker_register.jsp">JobseekerRegister</a>
        </div>
    </div>
</div>

</body>
</html>
