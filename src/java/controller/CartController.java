/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import model.CartItem;
import model.Product;
import service.CartServiceImp;
import service.ICartService;
import service.IProductService;
import service.ProductServiceImp;

/**
 *
 * @author ASUS
 */
@WebServlet(name = "CartController", urlPatterns = {"/cart"})
public class CartController extends HttpServlet {

    private IProductService productsevice;
    private ICartService cartservice;

    @Override
    public void init() {
        productsevice = new ProductServiceImp();
        cartservice = new CartServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }
        int totall=0;
        for(CartItem item : cart){
            totall+=item.getTotal();
        }
        request.setAttribute("totall", totall);
        session.setAttribute("cart", cart);
        request.getRequestDispatcher("/shop/cart.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        switch (action) {

            case "add": {
                int id = Integer.parseInt(request.getParameter("id"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                cartservice.addToCart(cart, productsevice.findProduct(id), quantity);
                break;
            }

            case "remove": {
                int id = Integer.parseInt(request.getParameter("id"));
                cartservice.removeToCart(cart, id);
                break;
            }

            case "update": {
                int id = Integer.parseInt(request.getParameter("id"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                cartservice.updateToCart(cart, id, quantity);
                break;
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart");
    }

}
