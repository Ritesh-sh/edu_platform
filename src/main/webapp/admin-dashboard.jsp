<%@ page import="com.example.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - EduPlatform</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f8f9fa;
            color: #343a40;
            line-height: 1.6;
        }

        /* Navigation Bar */
        .navbar {
            background-color: #343a40;
            padding: 1rem 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar-brand {
            font-weight: 700;
            color: #fff;
            font-size: 1.5rem;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            gap: 1.5rem;
        }

        .nav-link {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .nav-link:hover {
            color: #007bff;
        }

        /* Dashboard Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Welcome Card */
        .welcome-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 2rem;
            text-align: center;
            margin-bottom: 2rem;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .welcome-card h2 {
            font-weight: 700;
            color: #343a40;
            margin-bottom: 0.5rem;
        }

        .welcome-card p {
            color: #6c757d;
            font-size: 1.1rem;
        }

        /* Feature Cards Grid */
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        /* Feature Card */
        .feature-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .feature-content {
            padding: 2rem;
            text-align: center;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #007bff;
            display: inline-block;
            background-color: rgba(0, 123, 255, 0.1);
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1rem;
        }

        .feature-card h4 {
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .feature-card p {
            color: #6c757d;
            margin-bottom: 1.5rem;
            flex-grow: 1;
        }

        /* Button */
        .btn-custom {
            background: linear-gradient(90deg, #007bff, #0056b3);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            font-weight: 600;
            border-radius: 5px;
            transition: all 0.3s ease;
            cursor: pointer;
            text-align: center;
            width: 100%;
        }

        .btn-custom:hover {
            background: linear-gradient(90deg, #0056b3, #003d82);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 96, 179, 0.4);
        }
    </style>
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <a class="navbar-brand" href="#">EduPlatform</a>
        <div class="nav-links">
            <a class="nav-link" href="profile">Profile</a>
            <a class="nav-link" href="logout">Logout</a>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <!-- Welcome Card -->
        <div class="welcome-card">
            <h2>Welcome, Admin!</h2>
            <p>Administrator Dashboard</p>
        </div>

        <!-- Feature Cards Grid -->
        <div class="feature-grid">
            <!-- User Management Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h4>User Management</h4>
                    <p>Manage all system users</p>
                    <a href="users" class="btn-custom">Manage Users</a>
                </div>
            </div>

            <!-- Courses Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-book"></i>
                    </div>
                    <h4>Courses</h4>
                    <p>Manage all courses</p>
                    <a href="courses" class="btn-custom">Manage Courses</a>
                </div>
            </div>

            <!-- Branches Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-building"></i>
                    </div>
                    <h4>Branches</h4>
                    <p>Manage all branches</p>
                    <a href="branches" class="btn-custom">Manage Branches</a>
                </div>
            </div>

            <!-- Faculty Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-chalkboard-teacher"></i>
                    </div>
                    <h4>Faculty</h4>
                    <p>Manage faculty members</p>
                    <a href="faculty" class="btn-custom">Manage Faculty</a>
                </div>
            </div>

            <!-- Students Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <h4>Students</h4>
                    <p>Manage student enrollments</p>
                    <a href="students" class="btn-custom">Manage Students</a>
                </div>
            </div>

            <!-- Reports Card -->
            <div class="feature-card">
                <div class="feature-content">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4>Reports</h4>
                    <p>View system reports</p>
                    <a href="reports" class="btn-custom">View Reports</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>