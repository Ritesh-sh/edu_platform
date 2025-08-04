<%@ page import="com.example.model.User, java.text.SimpleDateFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    SimpleDateFormat dateFormat = new SimpleDateFormat("MMMM dd, yyyy");
    String formattedJoinedDate = user.getJoinedDate() != null ?
        dateFormat.format(user.getJoinedDate()) : "N/A";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - EduPlatform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .profile-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
            padding: 2rem;
        }
        .profile-header {
            text-align: center;
            margin-bottom: 2rem;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: #007bff;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            margin: 0 auto 1rem;
        }
        .profile-details {
            margin-bottom: 1.5rem;
        }
        .detail-label {
            font-weight: 600;
            color: #495057;
        }
        .detail-value {
            color: #212529;
        }
        .btn-edit {
            background: linear-gradient(90deg, #007bff, #0056b3);
            border: none;
            padding: 10px 20px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="dashboard.jsp">EduPlatform</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="dashboard.jsp">Dashboard</a>
                <a class="nav-link" href="logout">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card profile-card">
                    <div class="profile-header">
                        <div class="profile-avatar">
                            <%= user.getFullName() != null ?
                                user.getFullName().charAt(0) : user.getUsername().charAt(0) %>
                        </div>
                        <h2><%= user.getFullName() != null ? user.getFullName() : user.getUsername() %></h2>
                        <p class="text-muted"><%= user.getRole() %></p>
                    </div>

                    <div class="profile-details">
                        <h4 class="mb-4">Personal Information</h4>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <p class="detail-label">Username</p>
                                <p class="detail-value"><%= user.getUsername() %></p>
                            </div>
                            <div class="col-md-6">
                                <p class="detail-label">Email</p>
                                <p class="detail-value"><%= user.getEmail() != null ? user.getEmail() : "N/A" %></p>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <p class="detail-label">Role</p>
                                <p class="detail-value"><%= user.getRole() %></p>
                            </div>
                            <div class="col-md-6">
                                <p class="detail-label">Joined Date</p>
                                <p class="detail-value"><%= formattedJoinedDate %></p>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-12">
                                <p class="detail-label">Last Visit</p>
                                <p class="detail-value"><%= request.getAttribute("lastVisit") %></p>
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <p class="text-primary h4"><%= request.getAttribute("greeting") %></p>
                    </div>

                    <div class="d-flex justify-content-between mt-5">
                        <form method="post" action="profile" class="d-inline">
                            <button type="submit" name="clearCookie" value="true" class="btn btn-danger">
                                Clear Last Visit
                            </button>
                        </form>
                        <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>