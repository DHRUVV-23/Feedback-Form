<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Feedback Management System | Home</title>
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
                <li><a href="index.jsp" class="active">Home</a></li>
                <li><a href="feedback.jsp" class="nav-btn">Give Feedback</a></li>
                <li><a href="admin-login.jsp">Admin Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="container">
        
        <!-- Hero Section -->
        <section class="hero">
            <h1>Student Feedback Management System</h1>
            <p>
                An interactive and transparent academic feedback platform empowering students 
                to share constructive evaluations of subjects and faculty members to improve teaching quality.
            </p>
            <div class="hero-actions">
                <a href="feedback.jsp" class="btn btn-accent" style="font-size: 1.05rem; padding: 0.85rem 2rem;">
                    📝 Submit Student Feedback
                </a>
                <a href="admin-login.jsp" class="btn btn-secondary" style="font-size: 1.05rem; padding: 0.85rem 2rem;">
                    🔐 Administrator Login
                </a>
            </div>
        </section>

        <!-- Feature Cards -->
        <div class="features-grid">
            <div class="feature-box">
                <div class="feature-icon">📋</div>
                <h3>Structured Evaluation</h3>
                <p>Standardized 6-parameter rating system covering clarity, pacing, doubt resolution, and syllabus completion.</p>
            </div>

            <div class="feature-box">
                <div class="feature-icon">⚡</div>
                <h3>Simple &amp; Fast</h3>
                <p>Intuitive interface with dynamic forms, instant ratings, and seamless submission directly to the database.</p>
            </div>

            <div class="feature-box">
                <div class="feature-icon">📊</div>
                <h3>Faculty Analytics</h3>
                <p>Department administrators can review aggregated ratings and student comments to foster academic excellence.</p>
            </div>
        </div>

        <!-- Project Overview Card -->
        <div class="card">
            <div class="card-header">
                <h2 class="card-title">About the Project</h2>
                <p class="card-subtitle">Academic Architecture &amp; Technology Stack</p>
            </div>
            <p style="margin-bottom: 1rem; color: var(--text-main);">
                This web application demonstrates a classic <strong>Model-View-Controller (MVC)</strong> 
                architecture suitable for college engineering and computer science viva demonstrations:
            </p>
            <ul style="padding-left: 1.5rem; color: var(--text-muted); line-height: 1.8;">
                <li><strong>Presentation Layer (View):</strong> JSP pages, CSS3, JavaScript, and React 18 component widget.</li>
                <li><strong>Controller Layer:</strong> Java Servlets (`FeedbackServlet`, `AdminLoginServlet`, `AdminDashboardServlet`).</li>
                <li><strong>Business &amp; Data Layer (Model/DAO):</strong> Java POJOs and JDBC `PreparedStatement` data access.</li>
                <li><strong>Persistence Layer:</strong> MySQL database (`student_feedback_db`).</li>
                <li><strong>Application Container:</strong> Apache Tomcat Web Server.</li>
            </ul>
        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Student Feedback Management System. Designed for College Academic Mini-Project.</p>
        <p>Built with Java Servlets, JSP, JDBC, React &amp; MySQL on Apache Tomcat.</p>
    </footer>

</body>
</html>
