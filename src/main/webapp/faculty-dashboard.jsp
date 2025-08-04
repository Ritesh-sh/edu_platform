<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"FACULTY".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Dashboard - EduPlatform</title>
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
            transition: transform 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #28a745;
        }
        .btn-faculty {
            background: linear-gradient(90deg, #28a745, #218838);
            color: white;
            border: none;
            padding: 12px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-faculty:hover {
            background: linear-gradient(90deg, #218838, #1c7430);
            transform: translateY(-2px);
            color: white;
        }
        .welcome-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#">EduPlatform</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="profile">Profile</a>
                <a class="nav-link" href="logout">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row mb-4">
            <div class="col-md-8 mx-auto">
                <div class="card welcome-card text-center">
                    <div class="card-body">
                        <h2>Welcome, <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %>!</h2>
                        <p class="text-muted">Faculty Dashboard</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-6">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="bi bi-book"></i>
                        </div>
                        <h4>My Courses</h4>
                        <p>View and manage your courses</p>
                        <a href="my-courses" class="btn btn-faculty w-100">View Courses</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <h4>My Students</h4>
                        <p>View students in your courses</p>
                        <a href="my-students" class="btn btn-faculty w-100">View Students</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="bi bi-calendar-check"></i>
                        </div>
                        <h4>Attendance</h4>
                        <p>Manage student attendance</p>
                        <a href="attendance" class="btn btn-faculty w-100">Manage Attendance</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="bi bi-clipboard-data"></i>
                        </div>
                        <h4>Grades</h4>
                        <p>Enter and manage grades</p>
                        <a href="grades" class="btn btn-faculty w-100">Manage Grades</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.js"></script>
</body>
</html>