package com.example.servlet;

import com.example.model.User;
import com.example.util.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/faculty")
public class FacultyServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get branches from database
        List<String> branches = new ArrayList<>();
        String sql = "SELECT name FROM branches ORDER BY name";

        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                branches.add(rs.getString("name"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // Get courses from database
        List<String> courses = new ArrayList<>();
        String courseSql1 = "SELECT name FROM courses ORDER BY name";

        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(courseSql1)) {

            while (rs.next()) {
                courses.add(rs.getString("name"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // Get faculty members from database
        List<String> facultyList = new ArrayList<>();
        Map<String, String> facultyCourses = new HashMap<>();

        String facultySql = "SELECT u.id, u.username, u.full_name, b.name AS branch " +
                "FROM users u JOIN branches b ON u.id = b.created_by " +
                "WHERE u.role = 'FACULTY' ORDER BY u.full_name";

        String courseSql = "SELECT fc.faculty_id, c.name AS course_name " +
                "FROM faculty_courses fc JOIN courses c ON fc.course_id = c.id";

        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet facultyRs = stmt.executeQuery(facultySql)) {

            while (facultyRs.next()) {
                String facultyName = facultyRs.getString("full_name") != null ?
                        facultyRs.getString("full_name") : facultyRs.getString("username");
                String branch = facultyRs.getString("branch");
                facultyList.add(facultyName + " (" + branch + ")");
            }

            ResultSet courseRs = stmt.executeQuery(courseSql);
            while (courseRs.next()) {
                int facultyId = courseRs.getInt("faculty_id");
                String courseName = courseRs.getString("course_name");

                // Get faculty name for this faculty_id
                String facultyName = getFacultyName(facultyId, conn);
                if (facultyName != null) {
                    facultyCourses.put(facultyName, courseName);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("branches", branches);
        request.setAttribute("courses", courses);
        request.setAttribute("facultyList", facultyList);
        request.setAttribute("facultyCourses", facultyCourses);
        request.getRequestDispatcher("faculty.jsp").forward(request, response);
    }

    private String getFacultyName(int facultyId, Connection conn) throws SQLException {
        String sql = "SELECT full_name, username FROM users WHERE id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, facultyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getString("full_name") != null ?
                        rs.getString("full_name") : rs.getString("username");
            }
        }
        return null;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String facultyName = request.getParameter("facultyName");
        String facultyBranch = request.getParameter("facultyBranch");
        String course = request.getParameter("course");

        if (facultyName != null && !facultyName.trim().isEmpty() && facultyBranch != null) {
            addFaculty(facultyName, facultyBranch, course);
        }

        response.sendRedirect("faculty");
    }

    private void addFaculty(String facultyName, String facultyBranch, String courseName) {
        String sql = "INSERT INTO users (username, password, role, full_name) VALUES (?, ?, ?, ?)";
        String branchSql = "SELECT id FROM branches WHERE name = ?";
        String facultyCourseSql = "INSERT INTO faculty_courses (faculty_id, course_id) VALUES (?, ?)";
        String courseSql = "SELECT id FROM courses WHERE name = ?";

        try (Connection conn = DBUtil.getConnection()) {
            // Add faculty user
            try (PreparedStatement userStmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                userStmt.setString(1, facultyName);
                userStmt.setString(2, "default_password"); // Replace with proper password handling
                userStmt.setString(3, "FACULTY");
                userStmt.setString(4, facultyName);
                userStmt.executeUpdate();

                try (ResultSet generatedKeys = userStmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int facultyId = generatedKeys.getInt(1);

                        // Link faculty to branch
                        try (PreparedStatement branchStmt = conn.prepareStatement(branchSql)) {
                            branchStmt.setString(1, facultyBranch);
                            try (ResultSet rs = branchStmt.executeQuery()) {
                                if (rs.next()) {
                                    int branchId = rs.getInt("id");

                                    String createdByIdSql = "UPDATE branches SET created_by = ? WHERE id = ?";
                                    try (PreparedStatement updateStmt = conn.prepareStatement(createdByIdSql)) {
                                        updateStmt.setInt(1, facultyId);
                                        updateStmt.setInt(2, branchId);
                                        updateStmt.executeUpdate();
                                    }
                                }
                            }
                        }

                        // Link faculty to course if provided
                        if (courseName != null && !courseName.isEmpty()) {
                            try (PreparedStatement courseStmt = conn.prepareStatement(courseSql)) {
                                courseStmt.setString(1, courseName);
                                try (ResultSet rs = courseStmt.executeQuery()) {
                                    if (rs.next()) {
                                        int courseId = rs.getInt("id");

                                        try (PreparedStatement facultyCourseStmt = conn.prepareStatement(facultyCourseSql)) {
                                            facultyCourseStmt.setInt(1, facultyId);
                                            facultyCourseStmt.setInt(2, courseId);
                                            facultyCourseStmt.executeUpdate();
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}