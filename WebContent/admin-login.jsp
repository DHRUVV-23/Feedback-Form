<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administrator Login | College Feedback Portal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="index.jsp" class="nav-brand">
                <span>🎓 College Feedback Portal</span>
                <span class="brand-badge">Mini-Project</span>
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp">Home</a></li>
                <li><a href="feedback.jsp">Give Feedback</a></li>
                <li><a href="admin-login.jsp" class="active">Admin Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="container" style="max-width: 480px; margin-top: 3.5rem;">
        
        <div class="card" style="box-shadow: var(--shadow-lg);">
            
            <div class="card-header" style="text-align: center;">
                <div style="font-size: 2.5rem; margin-bottom: 0.5rem;">🔐</div>
                <h1 class="card-title">Admin Portal Login</h1>
                <p class="card-subtitle">Sign in to review and manage student feedback</p>
            </div>

            <!-- Error Notification Alert -->
            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null && !errorMessage.isEmpty()) {
            %>
                <div class="alert alert-danger">
                    <span>⚠️ <%= errorMessage %></span>
                </div>
            <%
                }
            %>

            <!-- Logout Notification Alert -->
            <%
                String msg = request.getParameter("msg");
                if ("logged_out".equals(msg)) {
            %>
                <div class="alert alert-success">
                    <span>✅ You have logged out successfully.</span>
                </div>
            <%
                }
            %>

            <!-- Login Form -->
            <form action="AdminLoginServlet" method="POST">
                
                <div class="form-group">
                    <label for="username" class="form-label">Admin Username</label>
                    <input type="text" id="username" name="username" class="form-control" placeholder="Enter username (e.g. admin)" required autofocus>
                </div>

                <div class="form-group">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" id="password" name="password" class="form-control" placeholder="Enter password (e.g. admin123)" required>
                </div>

                <div style="margin-top: 1.75rem;">
                    <button type="submit" class="btn btn-primary btn-block" style="padding: 0.85rem;">
                        Sign In to Dashboard →
                    </button>
                </div>

            </form>

            <!-- Predefined Credentials Notice for College Viva Demo -->
            <div style="margin-top: 1.5rem; padding: 0.85rem; background: #f1f5f9; border-radius: 6px; font-size: 0.82rem; border-left: 3px solid var(--secondary);">
                <strong>💡 Viva Demonstration Credentials:</strong><br>
                Username: <code style="color: var(--primary);">admin</code><br>
                Password: <code style="color: var(--primary);">admin123</code><br>
                <span style="color: var(--text-muted); font-size: 0.78rem;">
                    * Predefined account in <code>admin</code> table. Plain-text auth used strictly for college demonstration.
                </span>
            </div>

            <div style="text-align: center; margin-top: 1.5rem;">
                <a href="index.jsp" style="color: var(--text-muted); text-decoration: none; font-size: 0.9rem;">
                    ← Back to Home Page
                </a>
            </div>

        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Student Feedback Management System. College Mini-Project.</p>
    </footer>

</body>
</html>
