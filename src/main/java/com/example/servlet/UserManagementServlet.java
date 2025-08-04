package com.example.servlet;

import com.example.dao.UserDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/users")
public class UserManagementServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();

        if ("view".equals(action)) {
            String userId = request.getParameter("userId");
            if (userId != null && !userId.trim().isEmpty()) {
                int id = Integer.parseInt(userId);
                User viewUser = userDAO.getUserById(id);
                request.setAttribute("user", viewUser);
                request.getRequestDispatcher("view-user.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Invalid user ID");
                doGet(request, response);
            }
        } else if ("edit".equals(action)) {
            String userId = request.getParameter("userId");
            if (userId != null && !userId.trim().isEmpty()) {
                int id = Integer.parseInt(userId);
                User editUser = userDAO.getUserById(id);
                request.setAttribute("user", editUser);
                request.getRequestDispatcher("edit-user.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Invalid user ID");
                doGet(request, response);
            }
        } else {
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
            request.getRequestDispatcher("user-management.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();

        if ("create".equals(action)) {
            // Existing create logic
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");

            if (username != null && !username.trim().isEmpty() && password != null && !password.trim().isEmpty()) {
                User newUser = new User(username, password, role, fullName, email);
                if (userDAO.createUser(newUser)) {
                    request.setAttribute("successMessage", "User created successfully!");
                } else {
                    request.setAttribute("errorMessage", "Failed to create user. Username may already exist.");
                }
            } else {
                request.setAttribute("errorMessage", "Username and password are required");
            }
        } else if ("delete".equals(action)) {
            // Existing delete logic
            String userId = request.getParameter("userId");
            if (userId != null && !userId.trim().isEmpty()) {
                int id = Integer.parseInt(userId);
                if (userDAO.deleteUser(id)) {
                    request.setAttribute("successMessage", "User deleted successfully!");
                } else {
                    request.setAttribute("errorMessage", "Failed to delete user.");
                }
            } else {
                request.setAttribute("errorMessage", "Invalid user ID");
            }
        } else if ("update".equals(action)) {
            // New update logic
            String userId = request.getParameter("userId");
            if (userId != null && !userId.trim().isEmpty()) {
                int id = Integer.parseInt(userId);
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String role = request.getParameter("role");
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");

                User updatedUser = new User(username, password, role, fullName, email);
                updatedUser.setId(id);

                if (userDAO.updateUser(updatedUser)) {
                    request.setAttribute("successMessage", "User updated successfully!");
                } else {
                    request.setAttribute("errorMessage", "Failed to update user.");
                }
            } else {
                request.setAttribute("errorMessage", "Invalid user ID");
            }
        }

        doGet(request, response);
    }
}