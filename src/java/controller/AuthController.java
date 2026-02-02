/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import service.IUserService;
import service.UserServiceImp;
import java.sql.Timestamp;
import java.util.List;
import model.User;

/**
 *
 * @author ASUS
 */
@WebServlet(name = "AuthController", urlPatterns = {"/login", "/register"})
public class AuthController extends HttpServlet {

    private IUserService userservice;

    @Override
    public void init() {
        userservice = new UserServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        if (uri.contains("login")) {
            request.getRequestDispatcher("/Modern-Login/login_register.jsp").forward(request, response);
        } else if (uri.contains("register")) {
            request.getRequestDispatcher("/Modern-Login/login_register.jsp").forward(request, response);

        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
 
            String uri = request.getRequestURI();
            if (uri.contains("login")) {
                postLogin(request, response);
            } else if (uri.contains("register")) {
                postRegister(request, response);

            }
    
    }

     protected void postRegister(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // 1. Validate
        if (username == null || username.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            request.setAttribute("registerError", "Please fill in all fields");
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/Modern-Login/login_register.jsp")
                    .forward(request, response);
            return;
        }

        // 2. Check duplicate email
        if (userservice.selectUserByEmail(email) != null) {
            request.setAttribute("registerError", "This email is already registered");
            request.setAttribute("username", username);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/Modern-Login/login_register.jsp")
                    .forward(request, response);
            return;
        }
       User user = new User();
            user.setUsername(username);
            user.setEmail(email);
            user.setStatus(true);
            user.setPassword(password);
 
        userservice.addUser(user);
        response.sendRedirect(request.getContextPath()+"/register");
 
        } catch (Exception e) {
              request.setAttribute("registerError", e.getMessage());
    request.getRequestDispatcher("/Modern-Login/login_register.jsp")
           .forward(request, response);
        }

    }

   protected void postLogin(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String remember = request.getParameter("remember");

     if (email == null || email.trim().isEmpty()
            || password == null || password.trim().isEmpty()) {

        request.setAttribute("loginError", "Please enter email and password");
        request.getRequestDispatcher("/Modern-Login/login_register.jsp")
                .forward(request, response);
        return;
    }

    User user = userservice.selectUserByEmail(email);

     if (user != null && user.getPassword().equals(password)) {

        HttpSession session = request.getSession();
        session.setAttribute("USER", user);   // ✅ lưu object user
        session.setAttribute("email", user.getEmail());
        session.setAttribute("role", user.getRole());

        // 3. Remember me
        if (remember != null) {
            Cookie c = new Cookie("EMAIL_COOKIE", email);
            c.setMaxAge(7 * 24 * 60 * 60); // 7 ngày
            c.setPath("/");
            response.addCookie(c);
        } else {
            Cookie c = new Cookie("EMAIL_COOKIE", "");
            c.setMaxAge(0); // xóa cookie
            c.setPath("/");
            response.addCookie(c);
        }

        response.sendRedirect(request.getContextPath() + "/shop");

    } else {
        request.setAttribute("loginError", "Email or password is incorrect");
        request.getRequestDispatcher("/Modern-Login/login_register.jsp")
                .forward(request, response);
    }
}


}
