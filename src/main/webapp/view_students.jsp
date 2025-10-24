<%@ page import="java.util.*" %>
<%@ page import="beans.StudentInformation" %>
<%@ page import="dao.StudentDAO" %>
<%@ page import="dao.StudentDAOImpl" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Students</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #444; padding: 8px; text-align: center; }
        th { background-color: #2e7d32; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .button {
            background-color: #2e7d32;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            margin-top: 15px;
            font-weight: bold;
        }
        .button:hover { background-color: #1b5e20; }
    </style>
</head>
<body>
    <h2>Student Records</h2>

    <%
        StudentDAO dao = new StudentDAOImpl();
        List<StudentInformation> students = dao.getAllStudents();
    %>

    <table>
        <tr>
            <th>Name</th>
            <th>Roll No</th>
            <th>Gender</th>
            <th>Branch</th>
            <th>Year/Sem</th>
            <th>Contact No</th>
        </tr>
        <%
        if (students != null && !students.isEmpty()) {
            for(StudentInformation s : students){
        %>
        <tr>
            <td><%= s.getName() %></td>
            <td><%= s.getRollNo() %></td>
            <td><%= s.getGender() %></td>
            <td><%= s.getBranch() %></td>
            <td><%= s.getYearSem() %></td>
            <td><%= s.getContactNo() %></td>
        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="6">No student records found.</td>
        </tr>
        <%
        }
        %>
    </table>

    <form action="downloadExcel" method="get">
        <input type="submit" value="Download Excel" class="button">
    </form>

    <br>
    <a href="student_form.jsp" class="button" style="background-color:#1565c0;">Back to Form</a>
</body>
</html>
