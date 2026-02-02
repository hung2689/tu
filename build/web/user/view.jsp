<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View User</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        .container {
            width: 600px;
            margin: 50px auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table th {
            text-align: left;
            background: #f0f0f0;
            padding: 10px;
            width: 35%;
        }

        table td {
            padding: 10px;
        }

        table tr:nth-child(even) {
            background-color: #fafafa;
        }

        .status-active {
            color: green;
            font-weight: bold;
        }

        .status-inactive {
            color: red;
            font-weight: bold;
        }

        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>User Detail</h1>

    <table>
        <tr>
            <th>ID</th>
            <td>${user.id}</td>
        </tr>

        <tr>
            <th>Name</th>
            <td>${user.username}</td>
        </tr>

        <tr>
            <th>Email</th>
            <td>${user.email}</td>
        </tr>

        <tr>
            <th>Country</th>
            <td>${user.country}</td>
        </tr>

        <tr>
            <th>Date of Birth</th>
            <td>${user.dob}</td>
        </tr>

        <tr>
            <th>Role</th>
            <td>${user.role}</td>
        </tr>

        <tr>
            <th>Status</th>
            <td>
                <c:choose>
                    <c:when test="${user.status}">
                        <span class="status-active">Active</span>
                    </c:when>
                    <c:otherwise>
                        <span class="status-inactive">Inactive</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>

    <div style="text-align: center;">
        <a href="demo?action=users" class="btn">Back to List</a>
    </div>
</div>

</body>
</html>
