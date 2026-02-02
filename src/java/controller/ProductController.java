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
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import model.Product;
import service.IProductService;
import service.ProductServiceImp;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.concurrent.TimeUnit;
 

/**
 *
 * @author ASUS
 */
@WebServlet(name = "ProductController", urlPatterns = {"/product"})
public class ProductController extends HttpServlet {
    
    private IProductService productService;
    
    @Override
    public void init() {
        productService = new ProductServiceImp();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }
        switch (action) {
            case "create":
                showCreate(request, response);
                break;
            case "update":
                showUpdate(request, response);
                break;
            case "remove":
                removeProduct(request, response);
                break;
            case "view":
                viewProduct(request, response);
                break;
            case "search":
                searchProduct(request, response);
                break;
            case "paging":
                pagingUser(request, response);
                break;
            default:
                getList(request, response);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }
        switch (action) {
            case "create":
                createProduct(request, response);
                break;
            case "update":
                updateProduct(request, response);
                break;
            
        }
    }
     protected void searchProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         try {
              String key = request.getParameter("key");
              List <Product> list = productService.searchProduct(key);
              request.setAttribute("list",list);
              request.getRequestDispatcher("/product/index.jsp").forward(request, response);
         } catch (Exception e) {
             e.printStackTrace();
         }
        
         
    }
     protected void viewProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         try {
              int id = Integer.parseInt(request.getParameter("id"));
              request.setAttribute("product",productService.findProduct(id));
              request.getRequestDispatcher("/product/view.jsp").forward(request, response);
         } catch (Exception e) {
         }
        
            }
    protected void createProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            String description = request.getParameter("description");
            int stock = Integer.parseInt(request.getParameter("stock"));
            
            if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0) {
                request.setAttribute("error", "Invalid product information!");
                request.getRequestDispatcher("/product/create.jsp").forward(request, response);
                return;
            }
            
            Product p = new Product(name, price, description, stock);
            productService.addProduct(p);
            
            response.sendRedirect("product");
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error while creating product!");
            request.getRequestDispatcher("createProduct.jsp").forward(request, response);
        }
    }
    
    protected void pagingUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int index = Integer.parseInt(request.getParameter("index"));
            int total = productService.CountProduct();
            int page = total / 10;
            if (total % 10 != 0) {
                page++;
            }
            List<Product> list = productService.pagingProduct(index);
            request.setAttribute("list", list);
            request.setAttribute("page", page);
            request.getRequestDispatcher("/product/index.jsp").forward(request, response);
        } catch (Exception e) {
        }
        
    }
    
    protected void getList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Product> list = productService.pagingProduct(1);
            int total = productService.CountProduct();
            int page = total / 10;
            if (total % 10 != 0) {
                page++;
            }
            request.setAttribute("list", list);
            request.setAttribute("page", page);
            request.getRequestDispatcher("/product/index.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    protected void showCreate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/product/create.jsp").forward(request, response);
    }
    
    protected void showUpdate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("product", productService.findProduct(id));
            request.getRequestDispatcher("/product/update.jsp").forward(request, response);
        } catch (Exception e) {
            
        }
    }

    protected void removeProduct(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            productService.deleteProduct(id);
            response.sendRedirect("product");
        } catch (Exception e) {
            
        }
    }
    
   protected void updateProduct(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    try {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        String description = request.getParameter("description");
        int stock = Integer.parseInt(request.getParameter("stock"));

        // ===== IMPORT DATE =====
        String importDateStr = request.getParameter("importDate");
        Timestamp importDate = null;
        Timestamp now = Timestamp.valueOf(LocalDateTime.now());

        if (importDateStr != null && !importDateStr.isEmpty()) {
            importDateStr = importDateStr.replace("T", " ") + ":00";
             importDate = Timestamp.valueOf(importDateStr);
         }
        
        // ===== VALIDATE =====
        if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0) {
            request.setAttribute("error", "Invalid product information!");
            request.getRequestDispatcher("/product/update.jsp").forward(request, response);
            return;
        }
        if(importDate.after(now)){
             request.setAttribute("error", "date not in the future");
            request.getRequestDispatcher("/product/update.jsp").forward(request, response);
            return;
        }

        // ===== SET PRODUCT =====
        Product p = new Product();
        p.setId(id);
        p.setName(name);
        p.setPrice(price);
        p.setDescription(description);
        p.setStock(stock);
        p.setImportDate(importDate); 

        productService.updateProduct(p);
        response.sendRedirect("product");

    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Error while updating product!");
        request.getRequestDispatcher("/product/update.jsp").forward(request, response);
    }
}

    
}
