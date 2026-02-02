<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Product</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #BED3FF;
            }

            .container {
                width: 500px;
                margin: 40px auto;
                background: #f7faff;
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
                color: #4d7cff;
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
                background: #e9f0ff;
                width: 35%;
            }

            table td {
                padding: 8px;
            }

            input[type="text"],
            input[type="number"],
            textarea {
                width: 100%;
                padding: 7px;
                border-radius: 4px;
                border: 1px solid #ccc;
            }

            textarea {
                resize: vertical;
                height: 80px;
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
            <h1>Product Management</h1>
            <h2><a href="product?action=list">← Back to Product List</a></h2>

            <form action="product?action=update" method="post">

                <!-- hidden id -->
                <input type="hidden" name="id" value="${product.id}" />

                <table>
                    <caption><h2>Edit Product</h2></caption>

                    <tr>
                        <th>Name</th>
                        <td>
                            <input type="text" name="name"
                                   value="${product.name}" required />
                        </td>
                    </tr>

                    <tr>
                        <th>Price</th>
                        <td>
                            <input type="number" name="price" step="0.01" min="0"
                                   value="${product.price}" required />
                        </td>
                    </tr>

                    <tr>
                        <th>Description</th>
                        <td>
                            <textarea name="description">${product.description}</textarea>
                        </td>
                    </tr>

                    <tr>
                        <th>Stock</th>
                        <td>
                            <input type="number" name="stock"
                                   value="${product.stock}" min="0" max="100000"required />
                        </td>
                    </tr>

                    <tr>
                        <th>Import Date</th>
                        <td>
                            <input type="datetime-local" name="importDate"
                                   value="${product.importDate != null 
                                            ? product.importDate.toString().replace(' ', 'T').substring(0,16)
                                            : ''}">

                        </td>
                    </tr>

                    <tr>
                        <td colspan="2" align="center">
                            <button type="submit" class="btn">Update Product</button>
                        </td>
                    </tr>
                </table>

            </form>
            <div class="error" >
                ${requestScope.error}
            </div>
        </div>


    </body>
</html>
