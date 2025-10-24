<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Counseling Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
        }
        .container {
            width: 40%;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px gray;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        input, select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        input[type=submit] {
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
        }
        input[type=submit]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Student Counseling Form</h2>
    <form action="StudentServlet" method="post">
        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Roll Number:</label>
        <input type="text" name="rollNo" required>

        <label>Gender:</label>
        <select name="gender" required>
            <option value="">--Select Gender--</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select>

        <label>Branch:</label>
        <input type="text" name="branch" required>

        <label>Year/Semester:</label>
        <input type="text" name="yearSem" required>

        <label>Contact Number:</label>
        <input type="text" name="contactNo" required>

        <input type="submit" value="Submit">
    </form>
</div>
<br>
<div style="text-align:center; margin-top:20px;">
    <form action="view_students.jsp" method="get">
        <button type="submit">View Students</button>
    </form>
</div>
</body>
</html>