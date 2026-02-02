package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import model.User;
import service.IUserService;
import service.UserServiceImp;
import userDAO.IUserDAO;
import userDAO.UserDAO;

/**
 *
 * @author ASUS
 */
@WebServlet(name = "UserController", urlPatterns = {"/demo"})
public class UserController extends HttpServlet {

    private IUserService u;

    public void init() {
        u = new UserServiceImp();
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
                removeUser(request, response);
                break;
            case "view":
                viewUser(request, response);
                break;
            case "search":
                searchUser(request, response);
                break;
            case "paging":
                pagingUser(request, response);
                break;
            default:
                getList(request, response);
                break;
        }
    }

    protected void searchUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            if (u.findUser(id) == null) {
                response.sendRedirect("demo");
                return;
            }
            request.setAttribute("user", u.findUser(id));
            request.getRequestDispatcher("/user/view.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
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
                createUser(request, response);
                break;
            case "update":
                updateUser(request, response);
                break;

        }
    }

    protected void getList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<User> list = u.pagingUser(1);
            int total = u.CountUser();
            int page = total / 10;
            if (total % 10 != 0) {
                page++;
            }
            request.setAttribute("page", page);
            request.setAttribute("list", list);
            request.getRequestDispatcher("/user/index.jsp").forward(request, response);
        } catch (Exception e) {
        }
    }

    protected void showCreate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/user/create.jsp").forward(request, response);
    }

    protected void showUpdate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        request.setAttribute("user", u.findUser(id));
        request.getRequestDispatcher("/user/update.jsp").forward(request, response);
    }

    protected void createUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String country = request.getParameter("country");
            String role = request.getParameter("role");
            boolean status = Boolean.parseBoolean(request.getParameter("status"));
            String password = request.getParameter("password");
            LocalDate dob = LocalDate.parse(request.getParameter("dob"));
            List<User> list = u.findAllUser();
            for (User u : list) {
                if (email.equals(u.getEmail())) {
                    request.setAttribute("error", "this email is duplicate");
                    request.getRequestDispatcher("/user/create.jsp").forward(request, response);
                    return;
                }
            }
            User user = new User();
            user.setUsername(name);
            user.setEmail(email);
            user.setCountry(country);
            user.setRole(role);
            user.setStatus(status);
            user.setPassword(password);
            user.setDob(dob);
            u.addUser(user);
            response.sendRedirect("demo?action=users");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Create user failed!");
            request.getRequestDispatcher("/user/create.jsp").forward(request, response);
        }
    }

    protected void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String country = request.getParameter("country");
            String role = request.getParameter("role");
            boolean status = Boolean.parseBoolean(request.getParameter("status"));
            String password = request.getParameter("password");
            LocalDate dob = LocalDate.parse(request.getParameter("dob"));
            u.updateUser(new User(id, name, email, country, role, status, password, dob));
            response.sendRedirect("demo?action=users");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "update user failed!");
            request.getRequestDispatcher("/user/update.jsp").forward(request, response);
        }
    }

    protected void removeUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            u.deleteUser(id);
            response.sendRedirect("demo");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void viewUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("user", u.findUser(id));
            request.getRequestDispatcher("/user/view.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void pagingUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int index = Integer.parseInt(request.getParameter("index"));
            int page = Integer.parseInt(request.getParameter("page"));
             List<User> list = u.pagingUser(index);
            request.setAttribute("page", page);
            request.setAttribute("list", list);
            request.getRequestDispatcher("/user/index.jsp").forward(request, response);
        } catch (Exception e) {

        }
    }

}
