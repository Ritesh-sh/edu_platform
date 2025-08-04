<%@ page import="java.util.ArrayList, java.util.List" %>
<%
    List<String> branches = (List<String>) request.getAttribute("branches");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Branches - EduPlatform</title>
    <style>
        /* Reset and base styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #343a40;
            line-height: 1.6;
        }

        /* Navbar styles */
        .navbar {
            background-color: #343a40;
            padding: 1rem 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: #fff;
            font-size: 1.5rem;
            text-decoration: none;
        }

        .nav-link {
            color: #fff;
            margin-left: 1.5rem;
            text-decoration: none;
            font-weight: 500;
        }

        .nav-link:hover {
            color: #007bff;
        }

        /* Main container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Card styles */
        .card {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 2rem;
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .card-body {
            padding: 2rem;
        }

        /* Form styles */
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            font-weight: 500;
            margin-bottom: 0.5rem;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 1rem;
        }

        /* Button styles */
        .btn {
            padding: 0.75rem 1.5rem;
            border-radius: 5px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
        }

        .btn-success {
            background: linear-gradient(90deg, #28a745, #218838);
            color: white;
        }

        .btn-success:hover {
            background: linear-gradient(90deg, #218838, #1c7430);
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(40, 167, 69, 0.3);
        }

        .btn-danger {
            background: linear-gradient(90deg, #dc3545, #c82333);
            color: white;
        }

        .btn-danger:hover {
            background: linear-gradient(90deg, #c82333, #b21f2d);
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(220, 53, 69, 0.3);
        }

        .btn-secondary {
            background: linear-gradient(90deg, #6c757d, #5a6268);
            color: white;
        }

        .btn-secondary:hover {
            background: linear-gradient(90deg, #5a6268, #4b545c);
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(108, 117, 125, 0.3);
        }

        /* List group styles */
        .list-group {
            list-style: none;
        }

        .list-group-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            margin-bottom: 0.5rem;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease;
        }

        .list-group-item:hover {
            transform: translateX(5px);
        }

        /* Header styles */
        h2, h3 {
            font-weight: 700;
            margin-bottom: 1.5rem;
        }

        /* Welcome message */
        .welcome-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        /* Empty state message */
        .empty-state {
            text-align: center;
            padding: 2rem;
            background-color: #f8f9fa;
            border-radius: 10px;
            margin-bottom: 1rem;
        }

        /* Animation keyframes */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .fade-in {
            animation: fadeIn 0.5s ease-in-out;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="dashboard.jsp">EduPlatform</a>
            <div class="nav-links">
                <a class="nav-link" href="logout">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <div class="card fade-in">
            <div class="card-body">
                <h2 class="welcome-header">Manage Branches</h2>

                <!-- Add Branch Form -->
                <form method="post" action="branches">
                    <div class="form-group">
                        <label for="branchName" class="form-label">Branch Name</label>
                        <input type="text" class="form-control" id="branchName" name="branchName" required>
                    </div>
                    <button type="submit" class="btn btn-success mb-4">Add Branch</button>
                </form>

                <!-- Branches List -->
                <h3>Your Branches</h3>
                <div class="list-group">
                    <% if (branches == null || branches.isEmpty()) { %>
                        <div class="empty-state">
                            <p>No branches added yet.</p>
                        </div>
                    <% } else { %>
                        <% for (String branch : branches) { %>
                            <div class="list-group-item">
                                <span><%= branch %></span>
                                <a href="branches?delete=<%= branch %>" class="btn btn-danger btn-sm">Delete</a>
                            </div>
                        <% } %>
                    <% } %>
                </div>

                <!-- Back to Dashboard Button -->
                <div class="mt-4">
                    <a href="admin-dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Simple animation for form submission feedback
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            if (form) {
                form.addEventListener('submit', function() {
                    const submitButton = form.querySelector('button[type="submit"]');
                    submitButton.textContent = 'Adding...';
                    submitButton.disabled = true;

                    // Reset button after short delay (simulation of server response)
                    setTimeout(function() {
                        submitButton.textContent = 'Add Branch';
                        submitButton.disabled = false;
                    }, 1000);
                });
            }

            // Animation for delete buttons
            const deleteButtons = document.querySelectorAll('.btn-danger.btn-sm');
            deleteButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const item = this.closest('.list-group-item');
                    item.style.opacity = '0.5';

                    // Remove item after short delay (simulation of server response)
                    setTimeout(function() {
                        item.style.display = 'none';
                    }, 500);
                });
            });
        });
    </script>
</body>
</html>