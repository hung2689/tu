<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html class="light" lang="vi">
    <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Giỏ hàng | Lavender</title>

        <!-- Tailwind CDN -->
        <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>

        <!-- Fonts -->
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet"/>

        <!-- Tailwind config -->
        <script>
            tailwind.config = {
                darkMode: "class",
                theme: {
                    extend: {
                        colors: {
                            primary: "#731dc9",
                            "primary-light": "#f3e8ff",
                            lavender: "#9d65e0",
                            "background-light": "#fbfaff",
                            "border-color": "#e2e1f0",
                        },
                        fontFamily: {
                            display: ["Inter", "sans-serif"]
                        },
                        maxWidth: {
                            page: "1200px",
                        }
                    },
                },
            }

            function changeQty(productId, delta) {
                const qtyInput = document.getElementById("qty-" + productId);
                let qty = parseInt(qtyInput.value);

                qty += delta;

                if (qty < 1)
                    qty = 1; // không cho nhỏ hơn 1

                qtyInput.value = qty;

                // submit form
                qtyInput.closest("form").submit();
            }
        </script>

        <style type="text/tailwindcss">
            @layer base {
                body {
                    @apply bg-background-light text-[#1a1523] font-display;
                }
            }
        </style>
    </head>

    <body class="min-h-screen pb-20">

        <!-- ================= HEADER ================= -->
        <header class="bg-white border-b border-border-color sticky top-0 z-50">
            <div class="max-w-page mx-auto h-24 flex items-center justify-between px-4 gap-12">
                <div class="flex items-center gap-6">
                    <div class="flex items-center gap-2">
                        <div class="bg-primary p-2 rounded-xl text-white">
                            <span class="material-symbols-outlined text-3xl">local_mall</span>
                        </div>
                        <span class="text-2xl font-bold text-primary">LAVENDER</span>
                    </div>
                    <div class="h-8 w-px bg-border-color"></div>
                    <h1 class="text-2xl font-medium text-primary">Giỏ Hàng</h1>
                </div>

                <div class="flex-1 max-w-2xl relative">
                    <input type="text"
                           class="w-full h-11 pl-4 pr-12 rounded-lg border-2 border-primary/20 focus:border-primary outline-none"
                           placeholder="Tìm kiếm sản phẩm trong giỏ hàng...">
                    <button class="absolute right-0 top-0 h-11 w-14 bg-primary text-white rounded-r-lg">
                        <span class="material-symbols-outlined">search</span>
                    </button>
                </div>
            </div>
        </header>

        <!-- ================= MAIN ================= -->
        <main class="max-w-page mx-auto px-4 mt-8">

            <!-- Header table -->
            <div class="bg-white rounded-t-lg border border-border-color p-4 grid grid-cols-[50px_1fr_150px_150px_150px_100px] text-sm text-gray-500">
                <div class="text-center"><input type="checkbox"></div>
                <div>Sản Phẩm</div>
                <div class="text-center">Đơn Giá</div>
                <div class="text-center">Số Lượng</div>
                <div class="text-center">Số Tiền</div>
                <div class="text-center">Thao Tác</div>
            </div>

            <!-- ================= PRODUCT LIST ================= -->
            <div class="bg-white border-x border-b border-border-color">

                <!-- LOOP PRODUCT -->
                <c:forEach items="${sessionScope.cart}" var="item">
                    <div class="grid grid-cols-[50px_1fr_150px_150px_150px_100px] items-center p-4 border-b hover:bg-lavender/5">

                        <!-- Checkbox -->
                        <div class="text-center">
                            <input type="checkbox" checked>
                        </div>

                        <!-- SẢN PHẨM (ẢNH + TÊN GỘP CHUNG) -->
                        <div class="flex items-center gap-4">
                            <div class="size-20 rounded-lg overflow-hidden border border-gray-100 bg-white shrink-0">
                                <img
                                    src="https://lh3.googleusercontent.com/aida-public/AB6AXuCUmLf_f4ZEgRWBEuH89X_FnWjv2OjN-Y_2U-sA8eS3e7N5c-_LqbViZ8JvU_UJF67L9ZlQl8O8BI9MnMYHqCt_YA7Y95avK6W-q-6ShqKjYA33LI_jQXOf6qCJjuWckOc5-Xi49Ht7Bp9DFFCGyNBoV-tW5nOn-ys7Khis4smTC9H2RhOrXuedFfQspElRkhhSwwz7GS3mGfH2Ylb15935-ei7iLt30B6KAR73SsvTovy7HAZWbLh2WT0LaWHyiV-DaTb6ekLxe6Y"
                                    class="w-full h-full object-cover"
                                    alt="Product"
                                    />
                            </div>

                            <div class="flex flex-col">
                                <span class="font-medium">
                                    ${item.product.name}
                                </span>
                                <span class="text-sm text-gray-500">
                                    ID: ${item.product.id}
                                </span>
                            </div>
                        </div>

                        <!-- ĐƠN GIÁ -->
                        <div class="text-center">
                            $<fmt:formatNumber value="${item.product.price}" pattern="#,##0.00"/>
                        </div>

                        <!-- SỐ LƯỢNG -->
                        <form action="cart?action=update" method="post" class="flex justify-center">
                            <input type="hidden" name="id" value="${item.product.id}">
                            <input type="hidden" name="quantity" id="qty-${item.product.id}" value="${item.quantity}">

                            <div class="flex border rounded overflow-hidden">
                                <button type="button"
                                        class="px-3 hover:bg-gray-100"
                                        onclick="changeQty(${item.product.id}, -1)">
                                    -
                                </button>

                                <input type="text"
                                       value="${item.quantity}"
                                       class="w-12 text-center border-x outline-none"
                                       readonly>

                                <button type="button"
                                        class="px-3 hover:bg-gray-100"
                                        onclick="changeQty(${item.product.id}, 1)">
                                    +
                                </button>
                            </div>
                        </form>


                        <!-- SỐ TIỀN -->
                        <div class="text-center font-bold text-primary">
                            $<fmt:formatNumber value="${item.getTotal()}" pattern="#,##0.00"/>

                        </div>

                        <!-- THAO TÁC -->
                        <div class="text-center">
                            <form action="cart" method="post">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="id" value="${item.getProduct().id}">
                                <button type="submit" class="text-gray-400 hover:text-red-500">
                                    <span class="material-symbols-outlined">delete</span>
                                </button>
                            </form>
                        </div>

                    </div>

                </c:forEach>

            </div>

            <div class="sticky bottom-4 z-40 bg-white rounded-lg border border-border-color shadow-xl">
                <div class="flex items-center justify-end px-6 py-3 border-b border-dashed border-gray-200 gap-4">
                    <div class="flex items-center gap-2 text-primary">
                        <span class="material-symbols-outlined text-sm">sell</span>
                        <span class="text-sm">Voucher ưu đãi riêng của bạn</span>
                    </div>
                    <button class="text-blue-600 text-sm hover:underline">Chọn hoặc nhập mã</button>
                </div>
                <div class="flex items-center h-20 px-6 justify-between">
                    <div class="flex items-center gap-6">
                        <div class="flex items-center gap-3">
                            <input class="h-5 w-5 rounded border-gray-300 text-primary focus:ring-primary" type="checkbox"/>
                            <span class="text-sm font-medium">Chọn Tất Cả (3)</span>
                        </div>
                        <button class="text-sm hover:text-red-500 transition-colors">Xóa</button>
                        <button class="text-sm hover:text-primary transition-colors">Lưu vào mục yêu thích</button>
                    </div>
                    <div class="flex items-center gap-8">
                        <div class="flex flex-col items-end">
                            <div class="flex items-center gap-3">
                                <span class="text-sm font-medium">Tổng thanh toán (2 sản phẩm):</span>
                                <span class="text-sm font-medium" style="color: red">${error}</span>
                                <span class="text-2xl font-bold text-primary">$${totall}</span>
                            </div>
                            <span class="text-xs text-gray-400">Tiết kiệm $45.000</span>
                        </div>
                        <form action="checkout" method="POST">
                            <button  class="bg-primary hover:bg-[#5d16a1] text-white px-12 h-14 rounded-lg font-bold text-lg tracking-wide transition-all shadow-lg shadow-primary/20">
                                MUA HÀNG
                            </button>
                        </form>
                    </div>
                </div>
            </div>



        </main>

    </body>
</html>
