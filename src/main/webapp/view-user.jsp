<%@ page import="com.example.model.User" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    User user = (User) request.getAttribute("user");
    if (user == null) {
        response.sendRedirect("user-management");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View User - EduPlatform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
        }
        .detail-label {
            font-weight: 600;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="admin-dashboard.jsp">EduPlatform</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="admin-dashboard.jsp">Dashboard</a>
                <a class="nav-link" href="profile">Profile</a>
                <a class="nav-link" href="logout">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="card mb-4">
            <div class="card-header bg-white">
                <h4 class="mb-0">User Details</h4>
            </div>
            <div class="card-body">
                <div class="mb-3">
                    <p class="detail-label">User ID:</p>
                    <p><%= user.getId() %></p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Full Name:</p>
                    <p><%= user.getFullName() != null ? user.getFullName() : "N/A" %></p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Username:</p>
                    <p><%= user.getUsername() %></p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Email:</p>
                    <p><%= user.getEmail() != null ? user.getEmail() : "N/A" %></p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Role:</p>
                    <p>
                        <span class="badge <% if ("ADMIN".equals(user.getRole())) { %>badge-admin<% } else if ("FACULTY".equals(user.getRole())) { %>badge-faculty<% } else { %>badge-student<% } %>">
                            <%= user.getRole() %>
                        </span>
                    </p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Joined Date:</p>
                    <p><%= user.getJoinedDate() != null ? user.getJoinedDate() : "N/A" %></p>
                </div>
                <div class="mb-3">
                    <p class="detail-label">Last Login:</p>
                    <p><%= user.getLastLogin() != null ? user.getLastLogin() : "Never" %></p>
                </div>
                <div class="d-flex justify-content-between">
                    <a href="edit-user?id=<%= user.getId() %>" class="btn btn-primary">Edit User</a>
                    <a href="users" class="btn btn-secondary">Back to User Management</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>