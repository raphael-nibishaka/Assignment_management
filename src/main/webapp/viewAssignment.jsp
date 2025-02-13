<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.submission.onlinesubmission.dao.AssignmentDAO, com.submission.onlinesubmission.model.Assignment, java.util.List" %>
<%
    String assignmentId = request.getParameter("assignmentId");
    AssignmentDAO assignmentDAO = new AssignmentDAO();
    Assignment assignment = assignmentDAO.getAssignmentById(Long.parseLong(assignmentId));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assignment Description</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #1a1a2e, #16213e);
            color: #f0f0f0;
            font-family: 'Poppins', sans-serif;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
            margin-top: 50px;
            max-width: 900px;
        }
        h2, p {
            text-align: center;
            font-weight: bold;
        }
        .back-btn {
            width: 150px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2><%= assignment.getTitle() %> - Description</h2>
    <p><%= assignment.getDescription() %></p>
    <a href="studentDashboard.jsp" class="btn btn-primary back-btn">Back to Dashboard</a>
</div>
</body>
</html>
