<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Submission Successful</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e7f5e6;
            text-align: center;
            margin-top: 100px;
        }
        .box {
            display: inline-block;
            background-color: white;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }
        .box h2 {
            color: #2e7d32;
            margin-bottom: 15px;
        }
        .box p {
            font-size: 16px;
            margin-bottom: 20px;
        }
        .button {
            background-color: #2e7d32;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            border: none;
            text-decoration: none;
            font-weight: bold;
            cursor: pointer;
        }
        .button:hover {
            background-color: #1b5e20;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>🎉 Form Submitted Successfully!</h2>
        <p>Your details have been recorded in the database.</p>
        <a href="student_form.jsp" class="button">Go Back to Form</a>
    </div>
</body>
</html>
