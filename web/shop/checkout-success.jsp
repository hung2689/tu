<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html class="light" lang="vi">
    <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Thanh Toán Thành Công - Lavender Fashion</title>
        <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700,0..1&amp;display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
        <script id="tailwind-config">
            tailwind.config = {
                darkMode: "class",
                theme: {
                    extend: {
                        colors: {
                            "primary": "#731dc9",
                            "background-light": "#f7f6f8",
                            "background-dark": "#191121",
                        },
                        fontFamily: {
                            "display": ["Inter"]
                        },
                        borderRadius: {"DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px"},
                    },
                },
            }
        </script>
        <style>
            .material-symbols-outlined {
                font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            }
            body {
                min-height: max(884px, 100dvh);
            }
        </style>
    </head>

    <body class="bg-background-light dark:bg-background-dark font-display text-[#140e1b] dark:text-white">

        <div class="max-w-[1200px] mx-auto px-4 py-8">

            <!-- ===== HEADER ===== -->
            <header class="mb-8">
                <div class="flex items-center justify-between mb-4">
                    <div class="flex items-center gap-2">
                        <div class="bg-primary p-2 rounded-lg">
                            <span class="material-symbols-outlined text-white">local_mall</span>
                        </div>
                        <span class="text-xl font-bold text-primary">LAVENDER</span>
                    </div>
                </div>
            </header>

            <!-- Hero Success Section -->
            <section class="flex flex-col items-center justify-center text-center py-12 mb-8">
                <div class="w-20 h-20 bg-primary/10 rounded-full flex items-center justify-center mb-6">
                    <span class="material-symbols-outlined text-primary text-5xl">check_circle</span>
                </div>
                <h1 class="text-3xl font-bold mb-3">Đặt hàng thành công!</h1>
                <p class="text-[#735095] dark:text-primary/70 mb-6 max-w-md">
                    Cảm ơn bạn đã mua sắm tại Lavender. Đơn hàng của bạn đã được tiếp nhận và đang trong quá trình xử lý.
                </p>
                <div class="flex gap-3">
                    <span class="bg-green-100 text-green-700 px-4 py-1.5 rounded-full text-xs font-bold uppercase tracking-wider flex items-center gap-1">
                        <span class="material-symbols-outlined text-sm">payments</span> Đã thanh toán
                    </span>
                    <span class="bg-primary/10 text-primary px-4 py-1.5 rounded-full text-xs font-bold uppercase tracking-wider flex items-center gap-1">
                        <span class="material-symbols-outlined text-sm">schedule</span> Đang xử lý
                    </span>
                </div>
            </section>
            <!-- ===== ORDER INFO ===== -->
            <div class="bg-white dark:bg-[#251b30] rounded-xl border p-6 mb-8">

                <h2 class="text-lg font-bold mb-1">
                    Chi tiết đơn hàng #${order.orderCode}
                </h2>
                <p class="text-sm text-[#735095]">
                    Ngày đặt: ${order.orderDate}
                </p>

                <!-- ===== PRODUCT TABLE ===== -->
                <div class="overflow-x-auto mt-6">
                    <table class="w-full">
                        <thead>
                            <tr class="text-sm text-[#735095]">
                                <th class="text-left py-3">Sản phẩm</th>
                                <th class="text-center">Phân loại</th>
                                <th class="text-center">Số lượng</th>
                                <th class="text-right">Đơn giá</th>
                                <th class="text-right">Thành tiền</th>
                            </tr>
                        </thead>

                        <tbody class="divide-y">
                            <c:forEach var="item" items="${orderDetails}">
                                <tr>
                                    <td class="py-4 flex items-center gap-4">
                                        <img src="${item.image}" class="w-16 h-20 rounded object-cover"/>
                                        <span class="font-bold">${item.productName}</span>
                                    </td>
                                    <td class="text-center">${item.variant}</td>
                                    <td class="text-center">${item.quantity}</td>
                                    <td class="text-right">${item.price}đ</td>
                                    <td class="text-right font-bold text-primary">
                                        ${item.total}đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- ===== CUSTOMER & TOTAL ===== -->
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

                <div class="lg:col-span-2 bg-white dark:bg-[#251b30] p-6 rounded-xl border">
                    <h3 class="font-bold mb-2">Thông tin người nhận</h3>
                    <p>${order.customerName}</p>
                    <p>${order.phone}</p>
                    <p class="text-sm text-[#735095]">${order.address}</p>
                </div>

                <div class="bg-white dark:bg-[#251b30] p-6 rounded-xl border">
                    <h3 class="font-bold mb-4">Tổng cộng</h3>

                    <div class="flex justify-between text-sm">
                        <span>Tạm tính</span>
                        <span>${order.subTotal}đ</span>
                    </div>

                    <div class="flex justify-between text-sm">
                        <span>Phí ship</span>
                        <span>${order.shippingFee}đ</span>
                    </div>

                    <div class="flex justify-between font-bold text-lg pt-4 border-t">
                        <span>Tổng thanh toán</span>
                        <span class="text-primary">${order.totalAmount}đ</span>
                    </div>
                </div>
            </div>

            <!-- ===== ACTION ===== -->
            <footer class="mt-12 flex justify-center gap-4">
                <a href="home" class="px-6 py-3 bg-primary text-white rounded-lg">
                    Tiếp tục mua sắm
                </a>
                <a href="order-history" class="px-6 py-3 border border-primary text-primary rounded-lg">
                    Lịch sử đơn hàng
                </a>
            </footer>

        </div>
    </body>
</html>
