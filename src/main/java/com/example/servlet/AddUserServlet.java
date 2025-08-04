package com.example.servlet;

import com.example.model.User;
import com.example.util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/add-user")
public class AddUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        if (username != null && !username.trim().isEmpty() &&
                password != null && !password.trim().isEmpty()) {

            try (Connection conn = DBUtil.getConnection()) {
                String sql = "INSERT INTO users (username, password, role, full_name, email) " +
                        "VALUES (?, ?, ?, ?, ?)";

                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, username);
                    stmt.setString(2, password); // In real app, hash the password
                    stmt.setString(3, role);
                    stmt.setString(4, fullName);
                    stmt.setString(5, email);
                    stmt.executeUpdate();
                }

                response.sendRedirect("user-management");
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Error adding user: " + e.getMessage());
                request.getRequestDispatcher("user-management.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("user-management.jsp").forward(request, response);
        }
    }
}