<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Feedback" %>
<%
    // Session Guard: Prevent direct URL access without logging in
    if (session == null || session.getAttribute("adminUser") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
    String adminUser = (String) session.getAttribute("adminUser");
    
    // Retrieve attributes passed from AdminDashboardServlet
    List<Feedback> feedbackList = (List<Feedback>) request.getAttribute("feedbackList");
    Integer totalSubmissions = (Integer) request.getAttribute("totalSubmissions");
    Double averageRating = (Double) request.getAttribute("averageRating");

    if (totalSubmissions == null) totalSubmissions = 0;
    if (averageRating == null) averageRating = 0.0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Student Feedback Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="AdminDashboardServlet" class="nav-brand">
                <span>🎓 Admin Control Center</span>
                <span class="brand-badge">Logged in: <%= adminUser %></span>
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp" target="_blank">View Portal ↗</a></li>
                <li><a href="LogoutServlet" class="btn btn-danger btn-sm" style="color: #fff;">🚪 Logout</a></li>
            </ul>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="container" style="max-width: 1250px;">
        
        <!-- Header Banner -->
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; flex-wrap: wrap; gap: 1rem;">
            <div>
                <h1 style="font-size: 1.75rem; color: var(--primary-dark);">Academic Feedback Dashboard</h1>
                <p style="color: var(--text-muted); font-size: 0.95rem;">Monitor student feedback, teaching effectiveness, and departmental reviews</p>
            </div>
            <div>
                <a href="AdminDashboardServlet" class="btn btn-secondary btn-sm">🔄 Refresh Data</a>
            </div>
        </div>

        <!-- Success Notification Alert (e.g. after deletion) -->
        <%
            String successMessage = (String) request.getAttribute("successMessage");
            if (successMessage != null && !successMessage.isEmpty()) {
        %>
            <div class="alert alert-success">
                <span>✅ <%= successMessage %></span>
            </div>
        <%
            }
        %>

        <!-- Summary Statistics Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon blue">📝</div>
                <div class="stat-details">
                    <h4>Total Submissions</h4>
                    <div class="stat-number"><%= totalSubmissions %></div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon green">★</div>
                <div class="stat-details">
                    <h4>Overall Avg Rating</h4>
                    <div class="stat-number"><%= averageRating %> <span style="font-size: 1rem; color: var(--text-muted);">/ 5.0</span></div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon amber">🏛️</div>
                <div class="stat-details">
                    <h4>Database Status</h4>
                    <div class="stat-number" style="font-size: 1.2rem; color: var(--success); margin-top: 0.35rem;">
                        Connected (MySQL)
                    </div>
                </div>
            </div>
        </div>

        <!-- Feedback Records Table Card -->
        <div class="card" style="padding: 1.5rem;">
            
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem; flex-wrap: wrap; gap: 1rem;">
                <h3 style="color: var(--primary-dark); font-size: 1.25rem;">Student Feedback Records</h3>
                
                <!-- Live Search Box -->
                <div style="max-width: 320px; width: 100%;">
                    <input type="text" id="tableSearch" class="form-control" placeholder="🔍 Search by student, subject, faculty..." style="padding: 0.5rem 0.85rem; font-size: 0.9rem;">
                </div>
            </div>

            <div class="table-responsive">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Student Details</th>
                            <th>Department</th>
                            <th>Year &amp; Sem</th>
                            <th>Subject &amp; Faculty</th>
                            <th>Overall Rating</th>
                            <th>Comments</th>
                            <th>Date</th>
                            <th style="text-align: center;">Actions</th>
                        </tr>
                    </thead>
                    <tbody id="feedbackTableBody">
                        <%
                            if (feedbackList != null && !feedbackList.isEmpty()) {
                                for (Feedback fb : feedbackList) {
                                    double avg = fb.getAverageRating();
                                    String badgeClass = "badge-average";
                                    if (avg >= 4.0) badgeClass = "badge-excellent";
                                    else if (avg >= 3.0) badgeClass = "badge-good";
                                    else if (avg < 2.5) badgeClass = "badge-poor";
                        %>
                        <tr>
                            <td><strong>#<%= fb.getId() %></strong></td>
                            <td>
                                <strong><%= fb.getStudentName() %></strong><br>
                                <small style="color: var(--text-muted);"><%= fb.getRollNumber() %></small>
                            </td>
                            <td><%= fb.getDepartment() %></td>
                            <td><%= fb.getYear() %><br><small style="color: var(--text-muted);"><%= fb.getSemester() %></small></td>
                            <td>
                                <strong><%= fb.getSubject() %></strong><br>
                                <small style="color: var(--secondary);"><%= fb.getFacultyName() %></small>
                            </td>
                            <td>
                                <span class="badge-rating <%= badgeClass %>">
                                    <%= avg %> ★
                                </span>
                            </td>
                            <td style="max-width: 200px;">
                                <%
                                    String comm = fb.getComments();
                                    if (comm != null && !comm.trim().isEmpty()) {
                                        if (comm.length() > 60) {
                                %>
                                    <span><%= comm.substring(0, 57) %>...</span>
                                <%
                                        } else {
                                %>
                                    <span><%= comm %></span>
                                <%
                                        }
                                    } else {
                                %>
                                    <span style="color: var(--text-muted); font-style: italic;">None</span>
                                <%
                                    }
                                %>
                            </td>
                            <td style="white-space: nowrap; font-size: 0.84rem; color: var(--text-muted);">
                                <%= fb.getFormattedDate() %>
                            </td>
                            <td style="white-space: nowrap; text-align: center;">
                                <!-- View Details Modal Button -->
                                <button type="button" class="btn btn-secondary btn-sm" 
                                    onclick="openFeedbackModal(
                                        '<%= fb.getId() %>',
                                        '<%= fb.getStudentName().replace("'", "\\'") %>',
                                        '<%= fb.getRollNumber().replace("'", "\\'") %>',
                                        '<%= fb.getDepartment().replace("'", "\\'") %>',
                                        '<%= fb.getYear() %> / <%= fb.getSemester() %>',
                                        '<%= fb.getSubject().replace("'", "\\'") %>',
                                        '<%= fb.getFacultyName().replace("'", "\\'") %>',
                                        '<%= fb.getQ1Rating() %>',
                                        '<%= fb.getQ2Rating() %>',
                                        '<%= fb.getQ3Rating() %>',
                                        '<%= fb.getQ4Rating() %>',
                                        '<%= fb.getQ5Rating() %>',
                                        '<%= fb.getQ6Rating() %>',
                                        '<%= fb.getComments() != null ? fb.getComments().replace("'", "\\'").replace("\n", " ") : "" %>',
                                        '<%= fb.getFormattedDate() %>'
                                    )" title="View All Questions">
                                    👁️ View
                                </button>

                                <!-- Delete Record Button -->
                                <button type="button" class="btn btn-danger btn-sm" 
                                    onclick="confirmDelete('<%= fb.getId() %>', '<%= fb.getStudentName().replace("'", "\\'") %>')" 
                                    title="Delete Record">
                                    🗑️ Delete
                                </button>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="9" style="text-align: center; padding: 2.5rem; color: var(--text-muted);">
                                📭 No student feedback submissions found in MySQL database.
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>

        </div>

    </div>

    <!-- Modal for Viewing Detailed 6 Question Ratings -->
    <div id="feedbackModal" class="modal-overlay">
        <div class="modal-content">
            <button class="modal-close" onclick="closeFeedbackModal()">&times;</button>
            <h2 style="color: var(--primary-dark); margin-bottom: 0.25rem;">Feedback Details</h2>
            <p id="modalStudentName" style="color: var(--primary); font-weight: 600; margin-bottom: 0.25rem;"></p>
            <p id="modalDept" style="color: var(--text-muted); font-size: 0.88rem;"></p>
            <p id="modalCourse" style="color: var(--text-muted); font-size: 0.88rem; margin-bottom: 1.25rem;"></p>

            <h4 style="border-bottom: 1px solid var(--border-color); padding-bottom: 0.35rem; margin-bottom: 0.85rem; color: var(--text-main);">
                Detailed Question Ratings:
            </h4>

            <div style="font-size: 0.92rem; line-height: 2;">
                <div><strong>1. Explains concepts clearly:</strong> <span id="modalQ1" style="float: right;"></span></div>
                <div><strong>2. Encourages questions:</strong> <span id="modalQ2" style="float: right;"></span></div>
                <div><strong>3. Completes syllabus properly:</strong> <span id="modalQ3" style="float: right;"></span></div>
                <div><strong>4. Uses suitable teaching methods:</strong> <span id="modalQ4" style="float: right;"></span></div>
                <div><strong>5. Punctual and regular:</strong> <span id="modalQ5" style="float: right;"></span></div>
                <div><strong>6. Overall satisfaction:</strong> <span id="modalQ6" style="float: right;"></span></div>
                <div style="border-top: 2px dashed var(--border-color); margin-top: 0.5rem; padding-top: 0.5rem;">
                    <strong>Overall Calculated Average:</strong> 
                    <span id="modalAvg" style="float: right; font-weight: 700; color: var(--primary-light);"></span>
                </div>
            </div>

            <h4 style="margin-top: 1.25rem; margin-bottom: 0.4rem; color: var(--text-main);">Comments:</h4>
            <div id="modalComments" style="background: #f8fafc; padding: 0.85rem; border-radius: 6px; border: 1px solid var(--border-color); font-size: 0.9rem; color: var(--text-main);"></div>

            <div style="margin-top: 0.75rem; font-size: 0.82rem; color: var(--text-muted);">
                Submitted on: <span id="modalDate"></span>
            </div>

            <div style="margin-top: 1.5rem; text-align: right;">
                <button type="button" class="btn btn-secondary btn-sm" onclick="closeFeedbackModal()">Close</button>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Student Feedback Management System.</p>
    </footer>

    <!-- JavaScript Helper -->
    <script src="js/script.js"></script>

</body>
</html>
