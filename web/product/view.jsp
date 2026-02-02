<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Product</title>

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
    <h1>Product Detail</h1>

    <table>
        <tr>
            <th>ID</th>
            <td>${product.id}</td>
        </tr>

        <tr>
            <th>Name</th>
            <td>${product.name}</td>
        </tr>

        <tr>
            <th>Price</th>
            <td>${product.price}</td>
        </tr>

        <tr>
            <th>Description</th>
            <td>${product.description}</td>
        </tr>

        <tr>
            <th>Stock</th>
            <td>${product.stock}</td>
        </tr>

        <tr>
            <th>Import Date</th>
            <td>${product.importDate}</td>
        </tr>
    </table>

    <div style="text-align: center;">
        <a href="product" class="btn">Back to Product List</a>
    </div>
</div>

</body>
</html>
