<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        .container {
            width: 500px;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1, h2 {
            text-align: center;
            margin-bottom: 10px;
        }

        h2 a {
            text-decoration: none;
            font-size: 14px;
            color: #007bff;
        }

        h2 a:hover {
            text-decoration: underline;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table th {
            text-align: left;
            padding: 8px;
            background: #f1f1f1;
            width: 35%;
        }

        table td {
            padding: 8px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="date"],
        select {
            width: 100%;
            padding: 7px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        .status-group {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .btn {
            padding: 10px 18px;
            background: #ffc107;
            color: black;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .btn:hover {
            background: #e0a800;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>User Management</h1>
    <h2><a href="demo?action=users">← Back to User List</a></h2>

    <form action="demo?action=update" method="post">

        <!-- hidden id -->
        <input type="hidden" name="id" value="${user.id}" />

        <table>
            <caption><h2>Edit User</h2></caption>

            <tr>
                <th>Name</th>
                <td>
                    <input type="text" name="name"
                           value="${user.username}" required />
                </td>
            </tr>

            <tr>
                <th>Email</th>
                <td>
                    <input type="email" name="email"
                           value="${user.email}" required />
                </td>
            </tr>

            <tr>
                <th>Country</th>
                <td>
                    <input type="text" name="country"
                           value="${user.country}" />
                </td>
            </tr>

            <tr>
                <th>Date of Birth</th>
                <td>
                    <input type="date" name="dob"
                           value="${user.dob}" required />
                </td>
            </tr>

            <tr>
                <th>Role</th>
                <td>
                    <select name="role">
                        <option value="User"
                            ${user.role == 'User' ? 'selected' : ''}>User</option>
                        <option value="Admin"
                            ${user.role == 'Admin' ? 'selected' : ''}>Admin</option>
                        <option value="Moderator"
                            ${user.role == 'Moderator' ? 'selected' : ''}>Moderator</option>
                    </select>
                </td>
            </tr>

            <tr>
                <th>Status</th>
                <td class="status-group">
                    <label>
                        <input type="radio" name="status" value="true"
                               ${user.status ? 'checked' : ''} />
                        Active
                    </label>
                    <label>
                        <input type="radio" name="status" value="false"
                               ${!user.status ? 'checked' : ''} />
                        Inactive
                    </label>
                </td>
            </tr>

            <tr>
                <th>Password</th>
                <td>
                    <input type="password" name="password"
                           value="${user.password}" required />
                </td>
            </tr>

            <tr>
                <td colspan="2" align="center">
                    <button type="submit" class="btn">Update User</button>
                </td>
            </tr>
        </table>

    </form>
</div>

</body>
</html>
