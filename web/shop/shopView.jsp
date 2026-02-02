<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en" class="light">

    <head>
        <meta charset="UTF-8">
        <title>Lavender Bloom</title>


        <!-- Fonts -->
        <script>
            document.addEventListener("DOMContentLoaded", function () {

                document.querySelectorAll(".quantity-box").forEach(box => {
                    const minusBtn = box.querySelector(".btn-minus");
                    const plusBtn = box.querySelector(".btn-plus");
                    const input = box.querySelector(".quantity-input");

                    const maxStock = parseInt(input.dataset.stock);

                    minusBtn.addEventListener("click", () => {
                        let value = parseInt(input.value) || 0;
                        if (value > 1)
                            input.value = value - 1;
                    });

                    plusBtn.addEventListener("click", () => {
                        let value = parseInt(input.value) || 0;
                        if (value < maxStock) {
                            input.value = value + 1;
                        } else {
                            alert("Số lượng vượt quá tồn kho!");
                        }
                    });
                });

            });
        </script>

        <script>
            function addToCart(productId) {
                const qty = document.getElementById("qty-" + productId).value;

                fetch("${pageContext.request.contextPath}/cart", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: "action=add&id=" + productId + "&quantity=" + qty
                }).then(res => {
                    if (res.ok)
                        showPopup();
                });
            }

            function showPopup() {
                const popup = document.getElementById("cartOverlay");
                popup.classList.remove("hidden");
                popup.classList.add("flex");

                setTimeout(() => {
                    popup.classList.add("hidden");
                    popup.classList.remove("flex");
                }, 500);
            }
        </script>
        <script src="https://cdn.tailwindcss.com"></script>
        <script>
            tailwind.config = {
                theme: {
                    extend: {
                        colors: {
                            primary: "#a663e9",
                            "background-dark": "#191121"
                        }
                    }
                }
            }
        </script>

        <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&amp;display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght@100..700,0..1&amp;display=swap" rel="stylesheet"/>
        <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
        <script id="tailwind-config">
            tailwind.config = {
                darkMode: "class",
                theme: {
                    extend: {
                        colors: {
                            "primary": "#a663e9",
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

            document.addEventListener("DOMContentLoaded", function () {

                document.querySelectorAll(".quantity-box").forEach(box => {
                    const minusBtn = box.querySelector(".btn-minus");
                    const plusBtn = box.querySelector(".btn-plus");
                    const input = box.querySelector(".quantity-input");

                    minusBtn.addEventListener("click", () => {
                        let value = parseInt(input.value) || 0;
                        if (value > 0)
                            input.value = value - 1;
                    });

                    plusBtn.addEventListener("click", () => {
                        let value = parseInt(input.value) || 0;
                        input.value = value + 1;
                    });
                });

            });</script>

        <style>
            .material-symbols-outlined {
                font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            }
            body {
                font-family: 'Inter', sans-serif;
            }
            .max-w-1200 {
                max-width: 1200px;
            }
        </style>
        <style>
            body {
                min-height: max(884px, 100dvh);
            }
        </style>
    </head>
    <!-- Top Utility Bar -->
    <body class="bg-gray-100 font-[Inter] min-h-screen">

        <div class="w-full bg-white dark:bg-background-dark border-b border-gray-200 dark:border-gray-800">
            <div class="max-w-1200 mx-auto px-4 py-2 flex justify-between items-center text-xs font-medium text-gray-500 dark:text-gray-400">
                <div class="flex gap-4">
                    <a class="hover:text-primary" href="#">Track Order</a>
                    <a class="hover:text-primary" href="#">Help Center</a>
                </div>
                <div class="flex gap-4 items-center">
                    <a class="hover:text-primary" href="#">Login / Signup</a>
                    <div class="h-4 w-px bg-gray-300 dark:bg-gray-700"></div>
                    <div class="flex items-center gap-1 cursor-pointer hover:text-primary">
                        <span class="material-symbols-outlined text-lg"><a href="${pageContext.request.contextPath}/cart">shopping_cart</a></span>
                        <span><a href="${pageContext.request.contextPath}/cart">Cart (3)</a></span>
                    </div>
                </div>
            </div>
        </div>


        <header class="sticky top-0 z-50 bg-white/80 dark:bg-background-dark/80 backdrop-blur-md border-b border-gray-100 dark:border-gray-800">
            <div class="max-w-1200 mx-auto px-4 h-20 flex items-center justify-between gap-8">
                <!-- Logo -->
                <div class="flex items-center gap-2 shrink-0">
                    <div class="text-primary flex size-10 items-center justify-center bg-primary/10 rounded-lg">
                        <span class="material-symbols-outlined">local_florist</span>
                    </div>
                    <h1 class="text-2xl font-bold tracking-tight text-gray-900 dark:text-white">Lavender Bloom</h1>
                </div>
                <!-- Desktop Navigation -->
                <nav class="hidden lg:flex items-center gap-8">
                    <a class="text-sm font-semibold text-primary border-b-2 border-primary pb-1" href="#">Shop All</a>
                    <a class="text-sm font-semibold text-gray-600 dark:text-gray-300 hover:text-primary pb-1 transition-colors" href="#">Essential Oils</a>
                    <a class="text-sm font-semibold text-gray-600 dark:text-gray-300 hover:text-primary pb-1 transition-colors" href="#">Bath &amp; Body</a>
                    <a class="text-sm font-semibold text-gray-600 dark:text-gray-300 hover:text-primary pb-1 transition-colors" href="#">Gift Bundles</a>
                </nav>
                <!-- Search Bar -->
                <div class="flex-1 max-w-md">
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400 group-focus-within:text-primary">
                            <span class="material-symbols-outlined">search</span>
                        </div>
                        <input class="block w-full pl-10 pr-3 py-2 border border-gray-200 dark:border-gray-700 rounded-lg leading-5 bg-gray-50 dark:bg-gray-800 text-gray-900 dark:text-white placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary sm:text-sm" placeholder="Search for lavender products..." type="text"/>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="max-w-1200 mx-auto px-4 py-8">

            <!-- Breadcrumbs & Title -->
            <div class="mb-8">
                <nav aria-label="Breadcrumb" class="flex mb-4">
                    <ol class="inline-flex items-center space-x-1 md:space-x-3 text-xs text-gray-500">
                        <li class="inline-flex items-center">
                            <a class="hover:text-primary" href="#">Home</a>
                        </li>
                        <li>
                            <div class="flex items-center">
                                <span class="material-symbols-outlined text-sm mx-1">chevron_right</span>
                                <a class="hover:text-primary" href="#">Collections</a>
                            </div>
                        </li>
                        <li aria-current="page">
                            <div class="flex items-center">
                                <span class="material-symbols-outlined text-sm mx-1">chevron_right</span>
                                <span class="text-primary font-medium">Lavender Essentials</span>
                            </div>
                        </li>
                    </ol>
                </nav>
                <h2 class="text-3xl font-bold text-gray-900 dark:text-white mb-2">Lavender Essentials</h2>
                <p class="text-gray-600 dark:text-gray-400">Explore our curated collection of calming lavender products, hand-picked for your wellbeing.</p>
            </div>

            <!-- Toolbar: Sort and Filter -->
            <div class="flex items-center justify-between mb-6 pb-6 border-b border-gray-200 dark:border-gray-800">
                <div class="flex items-center gap-4">
                    <span class="text-sm font-medium text-gray-700 dark:text-gray-300">8 Products found</span>
                </div>
                <div class="flex items-center gap-4">
                    <label class="text-sm font-medium text-gray-700 dark:text-gray-300">Sort by:</label>
                    <select class="text-sm border-gray-300 dark:border-gray-700 rounded-md bg-white dark:bg-gray-800 dark:text-white focus:ring-primary">
                        <option>Featured</option>
                        <option>Newest Arrivals</option>
                        <option>Price: Low to High</option>
                        <option>Price: High to Low</option>
                    </select>
                </div>
            </div>
            <!-- Product Grid (4 items per row) -->
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
                <c:forEach items="${productList}" var="p">
                    <div class="bg-white dark:bg-gray-900 p-3 rounded-xl border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-md transition-shadow group">
                        <div class="relative aspect-square mb-4 overflow-hidden rounded-lg bg-gray-100 dark:bg-gray-800">
                            <img alt="Lavender Essential Oil" class="object-cover w-full h-full group-hover:scale-105 transition-transform duration-300" data-alt="Small glass bottle of lavender essential oil on a clean surface" src="https://lh3.googleusercontent.com/aida-public/AB6AXuAr150QhVwE4uNQuFJPEwB2Vlq6JQe7hC2_Lp8_C49x3l8WlQ5Zdf673t9LWcchOUoETLO1RnpT35hemnoLi2t4c4S-oDoL3DjkQe_cgtTaAFvcWsEWSAyGGb1waYiJf9kgjdyMSBZ2pFLB-0cR59u0Dtm-VhrBJXhyQhY-cGAajOl2kqqaqtzJBC8iOWOaJ3QvAMbljtNdeh1x1s0G5emupWd-hABESru-X71OtenqrWNO3CGFOcVjRB1tysu7G12mILrLKjd2qmM"/>
                            <div class="absolute top-2 right-2 opacity-0 group-hover:opacity-100 transition-opacity">
                                <button class="p-2 bg-white rounded-full shadow-lg text-gray-600 hover:text-primary">
                                    <span class="material-symbols-outlined text-xl">favorite</span>
                                </button>
                            </div>
                        </div>
                        <div class="px-1">
                            <div class="flex items-center gap-1 mb-1">
                                <span class="material-symbols-outlined text-yellow-400 text-sm fill-current">star</span>
                                <span class="text-xs font-medium text-gray-500">4.8 (120)</span>
                            </div>
                            <h3 class="text-sm font-semibold text-gray-900 dark:text-white mb-1 line-clamp-2">${p.name}</h3>
                            <p class="text-primary font-bold text-lg mb-4">$${p.price}</p>
                            <div class="flex items-center gap-2 mt-auto">
                                <div class="flex items-center border border-gray-200 dark:border-gray-700 rounded-md overflow-hidden quantity-box">
                                    <button class="px-2 py-1 text-gray-500 hover:bg-gray-100 dark:hover:bg-gray-800 btn-minus">-</button>

                                    <input
                                        id="qty-${p.id}"
                                        data-stock="${p.stock}"
                                        class="w-8 border-none p-0 text-center text-xs focus:ring-0 bg-transparent dark:text-white quantity-input"
                                        type="text"
                                        value="1"
                                        readonly
                                        />


                                    <button class="px-2 py-1 text-gray-500 hover:bg-gray-100 dark:hover:bg-gray-800 btn-plus">+</button>
                                </div>

                                <button  onclick="addToCart(${p.id})" class="flex-1 bg-primary text-white text-xs font-bold py-2 rounded-md hover:bg-primary/90 transition-colors flex items-center justify-center gap-1">
                                    <span class="material-symbols-outlined text-sm">add_shopping_cart</span>
                                    Add
                                </button>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <!-- Product Card Loop Simulation -->
            </div>

            <footer class="mt-16 bg-white dark:bg-background-dark border-t border-gray-200 dark:border-gray-800 py-12">
                <div class="max-w-1200 mx-auto px-4 grid grid-cols-1 md:grid-cols-4 gap-8">

                    <!-- Logo + desc -->
                    <div>
                        <div class="flex items-center gap-2 mb-4">
                            <div class="text-primary flex w-8 h-8 items-center justify-center bg-primary/10 rounded-lg">
                                <span class="material-symbols-outlined">local_florist</span>
                            </div>
                            <span class="text-lg font-bold text-gray-900 dark:text-white">
                                Lavender Bloom
                            </span>
                        </div>
                        <p class="text-sm text-gray-500 dark:text-gray-400">
                            Bringing the calming essence of organic lavender from our fields to your home.
                        </p>
                    </div>

                    <!-- Shop -->
                    <div>
                        <h4 class="font-bold text-gray-900 dark:text-white mb-4">Shop</h4>
                        <ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
                            <li><a href="#" class="hover:text-primary">All Products</a></li>
                            <li><a href="#" class="hover:text-primary">Best Sellers</a></li>
                            <li><a href="#" class="hover:text-primary">New Arrivals</a></li>
                            <li><a href="#" class="hover:text-primary">Sale</a></li>
                        </ul>
                    </div>

                    <!-- Support -->
                    <div>
                        <h4 class="font-bold text-gray-900 dark:text-white mb-4">Support</h4>
                        <ul class="space-y-2 text-sm text-gray-600 dark:text-gray-400">
                            <li><a href="#" class="hover:text-primary">Contact Us</a></li>
                            <li><a href="#" class="hover:text-primary">Shipping Policy</a></li>
                            <li><a href="#" class="hover:text-primary">Returns & Exchanges</a></li>
                            <li><a href="#" class="hover:text-primary">FAQ</a></li>
                        </ul>
                    </div>

                    <!-- Newsletter -->
                    <div>
                        <h4 class="font-bold text-gray-900 dark:text-white mb-4">
                            Join our Newsletter
                        </h4>
                        <div class="flex gap-2">
                            <input
                                type="email"
                                placeholder="Email address"
                                class="flex-1 text-sm border border-gray-300 dark:border-gray-700 rounded-md bg-gray-50 dark:bg-gray-800 focus:outline-none focus:ring-2 focus:ring-primary"
                                />
                            <button class="bg-primary text-white px-4 py-2 rounded-md text-sm font-bold hover:bg-primary/90">
                                Join
                            </button>
                        </div>
                    </div>

                </div>

                <!-- bottom -->
                <div class="max-w-1200 mx-auto px-4 mt-12 pt-8 border-t border-gray-100 dark:border-gray-800 flex justify-between items-center text-xs text-gray-400">
                    <p>© 2024 Lavender Bloom. All rights reserved.</p>
                    <div class="flex gap-4">
                        <a href="#" class="hover:text-primary">Privacy Policy</a>
                        <a href="#" class="hover:text-primary">Terms of Service</a>
                    </div>
                </div>
            </footer>


            <!-- POPUP -->
            <div id="cartOverlay"
                 class="fixed inset-0 bg-black/50 hidden items-center justify-center z-50">
                <div class="bg-white p-6 rounded-xl w-[320px] text-center">
                    <div class="text-green-500 text-4xl mb-3">✔</div>
                    <h3 class="font-semibold text-lg mb-4">
                        Đã thêm vào giỏ hàng
                    </h3>
                    <a href="${pageContext.request.contextPath}/cart"
                       class="block bg-purple-600 text-white py-2 rounded font-semibold">
                        Xem giỏ hàng
                    </a>
                </div>
            </div>

    </body>
</html>
