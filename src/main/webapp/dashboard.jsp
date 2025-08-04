<%@ page import="java.util.Date" %>
<% if (session.getAttribute("username") == null) { response.sendRedirect("login"); return; } %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - EduPlatform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
            padding: 2rem;
        }
        h2 {
            font-weight: 700;
            color: #343a40;
        }
        .btn-custom {
            background: linear-gradient(90deg, #007bff, #0056b3);
            color: white;
            border: none;
            padding: 12px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            background: linear-gradient(90deg, #0056b3, #003d82);
            transform: translateY(-2px);
            color: white;
        }
        .btn-info {
            background: linear-gradient(90deg, #17a2b8, #117a8b);
        }
        .btn-info:hover {
            background: linear-gradient(90deg, #117a8b, #0c5f6d);
        }
        footer {
            background: #343a40;
            color: white;
            padding: 1rem 0;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">EduPlatform</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="logout">Logout</a>
            </div>
        </div>
    </nav>
    <div class="container mt-5">
        <div class="card mx-auto" style="max-width: 500px;">
            <div class="card-body text-center">
                <h2>Welcome, <%= session.getAttribute("username") %>!</h2>
                <p class="text-muted mb-2">Login Time: <%= session.getAttribute("loginTime") %></p>
                <p class="text-muted mb-4">Role: <%= session.getAttribute("role") %></p>
                <div class="d-grid gap-3">
                    <% if ("Admin".equals(session.getAttribute("role"))) { %>
                        <a href="courses" class="btn btn-custom">Manage Courses</a>
                        <a href="branches" class="btn btn-custom">Manage Branches</a>
                        <a href="faculty" class="btn btn-custom">Manage Faculty</a>
                    <% } %>
                    <a href="profile" class="btn btn-custom">Profile</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>