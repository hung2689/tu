<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>User List</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #BED3FF; /* xanh non pastel */
            }
            h2 {
                text-align: center;
            }

            h2 a {
                text-decoration: none;
                font-size: 14px;
                color: #4d7cff;
            }

            h2 a:hover {
                text-decoration: underline;
            }

            .container {
                width: 95%;
                margin: 30px auto;
                background: #fff;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            h1 {
                text-align: center;
                margin-bottom: 20px;
            }

            .top-bar {
                display: flex;
                justify-content: space-between;
                margin-bottom: 15px;
            }

            .btn {
                padding: 8px 14px;
                background: #007bff;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                font-size: 14px;
            }

            .btn:hover {
                background: #0056b3;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            table th {
                background: #343a40;
                color: white;
                padding: 10px;
                text-align: center;
            }

            table td {
                padding: 8px;
                text-align: center;
                border-bottom: 1px solid #ddd;
            }

            table tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            .action a {
                margin: 0 4px;
                padding: 5px 10px;
                border-radius: 4px;
                font-size: 13px;
                text-decoration: none;
                color: white;
            }

            .remove {
                background: #dc3545;
            }

            .update {
                background: #ffc107;
                color: black;
            }

            .view {
                background: #28a745;
            }

            .action a:hover {
                opacity: 0.85;
            }
            .search-box {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .search-box input {
                padding: 8px;
                width: 180px;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            .search-box button {
                padding: 8px 14px;
                background: #28a745;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 14px;
            }

            .search-box button:hover {
                background: #1e7e34;
            }
            .paging {
                margin-top: 20px;
                text-align: center;
            }

            .page-item {
                display: inline-block;
                margin: 0 4px;
                padding: 8px 14px;
                background: #e9f0ff;        /* xanh rất nhạt */
                color: #2f4fb1;
                text-decoration: none;
                border-radius: 6px;
                font-weight: 500;
                transition: all 0.25s ease;
            }

            .page-item:hover {
                background: #4d7cff;        /* xanh đậm */
                color: white;
                transform: translateY(-1px);
                box-shadow: 0 4px 8px rgba(77,124,255,0.3);
            }

        </style>
    </head>

    <body>
        <div class="container">
            <h1>Product Management</h1>
            <c:if test="${not empty param.key}">
                <h2>
                    <a href="product?action=list">← Back to Product List</a>
                </h2>
            </c:if>

            <div class="top-bar">
                <!-- Search Product -->
                <form class="search-box" action="product?action=search" method="get">
                    <input type="hidden" name="action" value="search"/>
                    <input type="text" name="key" placeholder="Search Product" required />
                    <button type="submit">Search</button>
                </form>

                <b style="color: red">${requestScope.error}</b>

                <!-- Create Product -->
                <a class="btn" href="product?action=create">+ Create New Product</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Description</th>
                        <th>Stock</th>
                        <th>Import Date</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="p" items="${requestScope.list}">
                        <tr>
                            <td>${p.id}</td>
                            <td>${p.name}</td>
                            <td>${p.price}</td>
                            <td>${p.description}</td>
                            <td>${p.stock}</td>
                            <td>${p.importDate}</td>
                            <td class="action">
                                <a class="remove"
                                   href="product?action=remove&id=${p.id}"
                                   onclick="return confirm('Are you sure you want to delete this product?');">
                                    Remove
                                </a>

                                <a class="update" href="product?action=update&id=${p.id}">Update</a>
                                <a class="view" href="product?action=view&id=${p.id}">View</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <!-- Paging -->
            <div class="paging">
                <c:forEach begin="1" end="${page}" var="i">
                    <a href="product?action=paging&index=${i}"
                       class="page-item">${i}</a>
                </c:forEach>
            </div>

        </div>

    </body>
</html>
