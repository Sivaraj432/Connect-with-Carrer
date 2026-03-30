<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply for Job</title>

<style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Poppins", sans-serif; }

    body {
        background: linear-gradient(135deg, #00bfa5, #80deea);
        height: 100vh; width: 100vw;
        display: flex; justify-content: center; align-items: center;
        padding: 30px; 
    }

    .apply-container {
        background: #fff;
        width: 100%; max-width: 330px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        padding: 18px 20px;
        text-align: center;
    }

    h2 { color: #00796b; margin-bottom: 8px; font-size: 18px; }
    p { color: #555; margin-bottom: 12px; font-size: 12px; }

    label {
        display: block; text-align: left; margin-bottom: 3px;
        font-weight: 600; color: #333; font-size: 12px;
    }

    input, textarea {
        width: 100%; padding: 6px;
        margin-bottom: 10px; border-radius: 5px;
        border: 1px solid #ccc; font-size: 12px;
        outline: none;
    }

    textarea { height: 50px; resize: none; }

    .file-input {
        border: 1.5px dashed #009688; border-radius: 5px;
        background: #f4f4f4;
        padding: 10px 5px; margin-bottom: 10px;
        cursor: pointer; position: relative; text-align: center;
    }

    .file-input input { position: absolute; opacity: 0; width: 100%; height: 100%; cursor: pointer; }
    .file-input span { color: #00796b; font-weight: 600; font-size: 12px; }

    .btn-apply {
        width: 100%; background: #009688; color: white;
        padding: 7px; border: none; border-radius: 6px;
        font-size: 12px; font-weight: 600;a
        cursor: pointer; transition: 0.3s;
    }
    .btn-apply:hover { background: #00796b; transform: scale(1.03); }
</style>

</head>
<body>

<div class="apply-container">

    <h2>Apply for Job</h2>
    <p>Fill your details and upload resume</p>

    <form method="post" action="ApplyJobServlet">

        <label>Full Name</label>
        <input type="text" name="fullname" placeholder="Name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Email" required>

        <label>Job Title</label>
        <input type="text" name="job_title" placeholder="Job Title" required>

        <label>Cover Letter</label>
        <textarea name="cover_letter" placeholder="Write something..."></textarea>

        <label>phone number</label>
        <input type="text" name="phone" placeholder="Phone number" required>

        <button type="submit" class="btn-apply">Apply Now</button>

    </form>
</div>

</body>
</html>
