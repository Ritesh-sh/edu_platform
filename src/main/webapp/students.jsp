<%@ page import="com.example.model.User, java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<User> students = (List<User>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management - EduPlatform</title>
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
        }
        .student-table th {
            background-color: #f8f9fa;
            font-weight: 600;
        }
        .badge-student {
            background-color: #17a2b8;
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
                <h4 class="mb-0">Student Management</h4>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table student-table">
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Full Name</th>
                                <th>Username</th>
                                <th>Email</th>
                                <th>Status</th>
                                <th>Joined Date</th>
                                <th>Last Login</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (students != null && !students.isEmpty()) { %>
                                <% for (User student : students) { %>
                                    <tr>
                                        <td><%= student.getId() %></td>
                                        <td><%= student.getFullName() != null ? student.getFullName() : "N/A" %></td>
                                        <td><%= student.getUsername() %></td>
                                        <td><%= student.getEmail() != null ? student.getEmail() : "N/A" %></td>
                                        <td>
                                            <span class="badge badge-student">Active</span>
                                        </td>
                                        <td><%= student.getJoinedDate() != null ? student.getJoinedDate() : "N/A" %></td>
                                        <td><%= student.getLastLogin() != null ? student.getLastLogin() : "Never" %></td>
                                        <td>
                                            <div class="btn-group">
                                                <a href="edit-student?id=<%= student.getId() %>" class="btn btn-sm btn-primary">Edit</a>
                                                <a href="view-student?id=<%= student.getId() %>" class="btn btn-sm btn-info">View</a>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            <% } else { %>
                                <tr>
                                    <td colspan="8" class="text-center">No students found</td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div class="d-flex justify-content-end mt-3">
                    <a href="admin-dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>