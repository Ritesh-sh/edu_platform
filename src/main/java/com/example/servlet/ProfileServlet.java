package com.example.servlet;

import com.example.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Set last visit cookie
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        String formattedDate = sdf.format(new Date());
        Cookie visitCookie = new Cookie("lastVisit", formattedDate);
        visitCookie.setMaxAge(60 * 60 * 24 * 30); // 30 days
        response.addCookie(visitCookie);

        // Get last visit from cookie
        String lastVisit = "This is your first visit!";
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("lastVisit".equals(cookie.getName())) {
                    try {
                        Date lastVisitDate = sdf.parse(cookie.getValue());
                        SimpleDateFormat readableFormat = new SimpleDateFormat("MMMM dd, yyyy 'at' hh:mm a");
                        lastVisit = "Your last visit was on: " + readableFormat.format(lastVisitDate);
                    } catch (Exception e) {
                        lastVisit = "Error retrieving last visit.";
                    }
                }
            }
        }
        request.setAttribute("lastVisit", lastVisit);

        // Set greeting based on time of day
        String greeting = getTimeBasedGreeting();
        request.setAttribute("greeting", greeting);

        // Set user details
        request.setAttribute("fullName", user.getFullName());
        request.setAttribute("email", user.getEmail());
        request.setAttribute("joinedDate", user.getJoinedDate());

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if ("true".equals(request.getParameter("clearCookie"))) {
            Cookie clearCookie = new Cookie("lastVisit", "");
            clearCookie.setMaxAge(0);
            response.addCookie(clearCookie);
        }
        response.sendRedirect("profile");
    }

    private String getTimeBasedGreeting() {
        int hour = new Date().getHours();
        if (hour < 12) return "Good Morning!";
        else if (hour < 18) return "Good Afternoon!";
        else return "Good Evening!";
    }
}