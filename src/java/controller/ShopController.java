package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Product;
import service.IProductService;
import service.ProductServiceImp;

@WebServlet(name = "ShopServlet", urlPatterns = {"/shop"})
public class ShopController extends HttpServlet {

    private IProductService productService;

    @Override
    public void init() throws ServletException {
        productService = new ProductServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

         List<Product> productList = productService.findAllProduct();

         request.setAttribute("productList", productList);

         request.getRequestDispatcher("/shop/shopView.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

         response.sendRedirect("shop");
    }
}
