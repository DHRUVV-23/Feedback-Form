<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Feedback" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback Submitted Successfully | College Portal</title>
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
                <li><a href="admin-login.jsp">Admin Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="container">
        
        <div class="card success-card">
            
            <div class="success-icon">✓</div>
            
            <h1 class="card-title" style="color: var(--success); margin-bottom: 0.5rem;">
                Feedback Submitted Successfully!
            </h1>
            
            <p style="color: var(--text-muted); font-size: 1rem;">
                Thank you for taking the time to share your academic experience. Your feedback has been recorded in the database.
            </p>

            <%
                Feedback feedback = (Feedback) request.getAttribute("feedback");
                if (feedback != null) {
            %>
            <!-- Submission Summary Card -->
            <div class="summary-details">
                <div class="summary-item">
                    <span>Student Name:</span>
                    <span><%= feedback.getStudentName() %> (<%= feedback.getRollNumber() %>)</span>
                </div>
                <div class="summary-item">
                    <span>Department &amp; Year:</span>
                    <span><%= feedback.getDepartment() %> - <%= feedback.getYear() %></span>
                </div>
                <div class="summary-item">
                    <span>Subject / Course:</span>
                    <span><%= feedback.getSubject() %></span>
                </div>
                <div class="summary-item">
                    <span>Faculty Member:</span>
                    <span><%= feedback.getFacultyName() %></span>
                </div>
                <div class="summary-item">
                    <span>Overall Rating Given:</span>
                    <span style="color: var(--primary-light); font-weight: 700;">
                        <%= feedback.getAverageRating() %> / 5.0 ★
                    </span>
                </div>
                <div class="summary-item">
                    <span>Status:</span>
                    <span style="color: var(--success); font-weight: 700;">Recorded in MySQL</span>
                </div>
            </div>
            <%
                }
            %>

            <!-- Action Buttons -->
            <div style="display: flex; justify-content: center; gap: 1rem; margin-top: 1.5rem; flex-wrap: wrap;">
                <a href="index.jsp" class="btn btn-secondary">
                    🏠 Return to Home
                </a>
                <a href="feedback.jsp" class="btn btn-primary">
                    ➕ Submit Another Feedback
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
