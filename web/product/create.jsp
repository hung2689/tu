<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Product</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #BED3FF;
        }

        .container {
            width: 550px;
            margin: 50px auto;
            background: #f7faff;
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
            color: #4d7cff;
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
            background: #e9f0ff;
            width: 35%;
        }

        table td {
            padding: 10px;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 95%;
            padding: 7px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        textarea {
            resize: vertical;
            height: 80px;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        .btn {
            padding: 10px 18px;
            background: #4d7cff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background: #355edc;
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
    <h1>Product Management</h1>
    <h2 style="text-align:center;">
        <a href="product?action=list">← Back to Product List</a>
    </h2>

    <form action="product?action=create" method="post">
        <table>
            <caption><h2>Add New Product</h2></caption>

            <tr>
                <th>Name:</th>
                <td>
                    <input type="text" name="name" required />
                </td>
            </tr>

            <tr>
                <th>Price:</th>
                <td>
                    <input type="number" name="price" step="0.01" required />
                </td>
            </tr>

            <tr>
                <th>Description:</th>
                <td>
                    <textarea name="description"></textarea>
                </td>
            </tr>

            <tr>
                <th>Stock:</th>
                <td>
                    <input type="number" name="stock" min="0" required />
                </td>
            </tr>

            <tr>
                <td colspan="2" align="center">
                    <input type="submit" class="btn" value="Save Product" />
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
