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
import java.sql.Timestamp;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validate input
        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        UserDAO userDAO = new UserDAO();
        User user = userDAO.authenticate(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());
            session.setAttribute("loginTime", new Timestamp(System.currentTimeMillis()));
            session.setAttribute("joinedDate", user.getJoinedDate());

            // Update last login time in database
            userDAO.updateLastLogin(user.getId());

            // Redirect based on role
            String redirectPage = "dashboard.jsp";
            switch (user.getRole().toUpperCase()) {
                case "ADMIN":
                    redirectPage = "admin-dashboard.jsp";
                    break;
                case "FACULTY":
                    redirectPage = "faculty-dashboard.jsp";
                    break;
                case "STUDENT":
                    redirectPage = "student-dashboard.jsp";
                    break;
            }
            response.sendRedirect(redirectPage);
        } else {
            request.setAttribute("errorMessage", "Invalid username or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            switch (user.getRole().toUpperCase()) {
                case "ADMIN":
                    response.sendRedirect("admin-dashboard.jsp");
                    break;
                case "FACULTY":
                    response.sendRedirect("faculty-dashboard.jsp");
                    break;
                case "STUDENT":
                    response.sendRedirect("student-dashboard.jsp");
                    break;
                default:
                    response.sendRedirect("dashboard.jsp");
            }
        } else {
            // Clear any previous login attempts
            request.getSession().invalidate();
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}