<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create User</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        .container {
            width: 550px;
            margin: 50px auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        h2 a {
            text-decoration: none;
            color: #007bff;
            font-size: 16px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table th {
            text-align: left;
            padding: 10px;
            background: #f0f0f0;
            width: 35%;
        }

        table td {
            padding: 10px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="date"],
        select {
            width: 95%;
            padding: 7px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        .btn {
            padding: 10px 18px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background: #218838;
        }

        .error {
            color: red;
            margin-top: 10px;
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>User Management</h1>
    <h2 style="text-align:center;">
        <a href="demo?action=users">← Back to User List</a>
    </h2>
 
    <form action="demo?action=create" method="post">
        <table>
            <caption><h2>Add New User</h2></caption>

            <tr>
                <th>Name:</th>
                <td>
                    <input type="text" name="name" required />
                </td>
            </tr>

            <tr>
                <th>Email:</th>
                <td>
                    <input type="email" name="email" required />
                </td>
            </tr>

            <tr>
                <th>Country:</th>
                <td>
                    <input type="text" name="country" />
                </td>
            </tr>

            <tr>
                <th>Date of Birth:</th>
                <td>
                    <input type="date" name="dob" required />
                </td>
            </tr>

            <tr>
                <th>Role:</th>
                <td>
                    <select name="role">
                        <option value="User">User</option>
                        <option value="Admin">Admin</option>
                        <option value="Moderator">Moderator</option>
                    </select>
                </td>
            </tr>

            <tr>
                <th>Status:</th>
                <td>
                    <input type="radio" name="status" value="true" checked /> Active
                    <input type="radio" name="status" value="false" /> Inactive
                </td>
            </tr>

            <tr>
                <th>Password:</th>
                <td>
                    <input type="password" name="password" required />
                </td>
            </tr>

            <tr>
                <td colspan="2" align="center">
                    <input type="submit" class="btn" value="Save User" />
                </td>
            </tr>
        </table>

        <div class="error">
            ${requestScope.error}
        </div>
    </form>
</div>

</body>
</html>
