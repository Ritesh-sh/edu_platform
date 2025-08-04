<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"STUDENT".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - EduPlatform</title>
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
            color: #17a2b8;
        }
        .btn-student {
            background: linear-gradient(90deg, #17a2b8, #117a8b);
            color: white;
            border: none;
            padding: 12px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-student:hover {
            background: linear-gradient(90deg, #117a8b, #0c5f6d);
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
                        <p class="text-muted">Student Dashboard</p>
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
                        <p>View your enrolled courses</p>
                        <a href="my-courses" class="btn btn-student w-100">View Courses</a>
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
                        <p>View your attendance records</p>
                        <a href="my-attendance" class="btn btn-student w-100">View Attendance</a>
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
                        <p>View your grades</p>
                        <a href="my-grades" class="btn btn-student w-100">View Grades</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card text-center">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="bi bi-person-lines-fill"></i>
                        </div>
                        <h4>Faculty</h4>
                        <p>View your faculty members</p>
                        <a href="my-faculty" class="btn btn-student w-100">View Faculty</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.js"></script>
</body>
</html>