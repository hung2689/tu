package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

import model.CartItem;
import model.Order;
import model.OrderDetail;
import model.Product;

import service.CheckoutIm;
import service.ICheckoutService;
import service.IProductService;
import service.ProductServiceImp;

import util.EmailUtil;   // 👈 IMPORT SEND MAIL

@WebServlet(name = "CheckOutController", urlPatterns = {"/checkout"})
public class CheckOutController extends HttpServlet {

    private ICheckoutService orderService;
    private IProductService productService;

    @Override
    public void init() {
        orderService = new CheckoutIm();
        productService = new ProductServiceImp();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

         List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            request.setAttribute("error", "vui lòng thêm sản phẩm vào giỏ");
            request.getRequestDispatcher("/shop/cart.jsp").forward(request, response);
            return;
        }

         Integer userId = 5;
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

         double totalPrice = 0;
        for (CartItem item : cart) {
            totalPrice += item.getTotal();
        }

         Order order = new Order();
        order.setUserId(userId);
        order.setTotalPrice(totalPrice);
        order.setStatus("Pending");

         List<OrderDetail> details = new ArrayList<>();
        for (CartItem item : cart) {
            OrderDetail d = new OrderDetail(
                    item.getProduct().getId(),
                    item.getQuantity(),
                    item.getTotal()
            );
             Product p =item.getProduct();
             p.setStock(item.getProduct().getStock()-item.getQuantity());
            try {
                productService.updateProduct(p);
            } catch (SQLException ex) {
                Logger.getLogger(CheckOutController.class.getName()).log(Level.SEVERE, null, ex);
            }
            details.add(d);
        }

         int success = orderService.checkout(order, details);
         
        if (success>0) {

             String email = (String) session.getAttribute("email");
            if (email == null) {
                email = "phamduyhung0809@gmail.com"; 
            }

            EmailUtil.sendOrderConfirm(
                    email,
                    success,   
                    totalPrice
            );
 
            session.removeAttribute("cart");
            response.sendRedirect(request.getContextPath()+"/shop/checkout-success.jsp");

        } else {
            response.sendRedirect(request.getContextPath()+"/shop/cart.jsp");
        }
    }
}
