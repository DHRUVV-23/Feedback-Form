<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Feedback Form | College Portal</title>
    <link rel="stylesheet" href="css/style.css">
    
    <!-- React & Babel via CDN for Interactive Rating UI Component (No Node.js/npm required) -->
    <script src="https://unpkg.com/react@18/umd/react.production.min.js" crossorigin></script>
    <script src="https://unpkg.com/react-dom@18/umd/react-dom.production.min.js" crossorigin></script>
    <script src="https://unpkg.com/@babel/standalone/babel.min.js"></script>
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
                <li><a href="feedback.jsp" class="active">Give Feedback</a></li>
                <li><a href="admin-login.jsp">Admin Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="container">
        
        <div class="card">
            <div class="card-header">
                <h1 class="card-title">Student Feedback Form</h1>
                <p class="card-subtitle">
                    Please provide your honest and objective feedback to help us maintain academic excellence.
                </p>
            </div>

            <!-- Server-Side Error Alert -->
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

            <!-- Feedback Form submitting to Java Servlet (FeedbackServlet) -->
            <form id="feedbackForm" action="FeedbackServlet" method="POST">
                
                <!-- Section 1: Student Information -->
                <h3 style="color: var(--primary); margin-bottom: 1rem; border-bottom: 1px solid var(--border-color); padding-bottom: 0.5rem;">
                    1. Student &amp; Academic Details
                </h3>

                <div class="form-row">
                    <div class="form-group">
                        <label for="studentName" class="form-label">Student Full Name <span class="required">*</span></label>
                        <input type="text" id="studentName" name="studentName" class="form-control" placeholder="e.g. Aarav Sharma" required>
                    </div>

                    <div class="form-group">
                        <label for="rollNumber" class="form-label">Roll Number / Student ID <span class="required">*</span></label>
                        <input type="text" id="rollNumber" name="rollNumber" class="form-control" placeholder="e.g. CS202301" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="department" class="form-label">Department / Branch <span class="required">*</span></label>
                        <select id="department" name="department" class="form-control" required>
                            <option value="">-- Select Department --</option>
                            <option value="Computer Science & Engineering">Computer Science &amp; Engineering</option>
                            <option value="Information Technology">Information Technology</option>
                            <option value="Electronics & Communication">Electronics &amp; Communication</option>
                            <option value="Electrical Engineering">Electrical Engineering</option>
                            <option value="Mechanical Engineering">Mechanical Engineering</option>
                            <option value="Civil Engineering">Civil Engineering</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="year" class="form-label">Year of Study <span class="required">*</span></label>
                        <select id="year" name="year" class="form-control" required>
                            <option value="">-- Select Year --</option>
                            <option value="1st Year">1st Year</option>
                            <option value="2nd Year">2nd Year</option>
                            <option value="3rd Year">3rd Year</option>
                            <option value="4th Year">4th Year</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="semester" class="form-label">Semester <span class="required">*</span></label>
                        <select id="semester" name="semester" class="form-control" required>
                            <option value="">-- Select Semester --</option>
                            <option value="Semester 1">Semester 1</option>
                            <option value="Semester 2">Semester 2</option>
                            <option value="Semester 3">Semester 3</option>
                            <option value="Semester 4">Semester 4</option>
                            <option value="Semester 5">Semester 5</option>
                            <option value="Semester 6">Semester 6</option>
                            <option value="Semester 7">Semester 7</option>
                            <option value="Semester 8">Semester 8</option>
                        </select>
                    </div>
                </div>

                <!-- Section 2: Course & Faculty Details -->
                <h3 style="color: var(--primary); margin-top: 1.5rem; margin-bottom: 1rem; border-bottom: 1px solid var(--border-color); padding-bottom: 0.5rem;">
                    2. Subject &amp; Faculty Information
                </h3>

                <div class="form-row">
                    <div class="form-group">
                        <label for="subject" class="form-label">Subject / Course Name <span class="required">*</span></label>
                        <input type="text" id="subject" name="subject" class="form-control" placeholder="e.g. Database Management Systems" required>
                    </div>

                    <div class="form-group">
                        <label for="facultyName" class="form-label">Faculty / Professor Name <span class="required">*</span></label>
                        <input type="text" id="facultyName" name="facultyName" class="form-control" placeholder="e.g. Prof. Rajesh Kumar" required>
                    </div>
                </div>

                <!-- Section 3: Feedback Evaluation Parameters -->
                <h3 style="color: var(--primary); margin-top: 1.5rem; margin-bottom: 0.5rem; border-bottom: 1px solid var(--border-color); padding-bottom: 0.5rem;">
                    3. Faculty Teaching Evaluation
                </h3>
                <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 1.25rem;">
                    Rating Scale: <strong>1 = Poor</strong> | <strong>2 = Fair</strong> | <strong>3 = Good</strong> | <strong>4 = Very Good</strong> | <strong>5 = Excellent</strong>
                </p>

                <!-- Container where React component mounts for interactive rating experience -->
                <div id="react-rating-container"></div>

                <!-- Fallback / Static HTML Questions in case React CDN is offline or unavailable -->
                <noscript id="static-rating-fallback">
                    <!-- Question 1 -->
                    <div class="rating-question-card" id="card-q1">
                        <div class="question-title">1. Faculty explains concepts clearly <span class="required">*</span></div>
                        <div class="rating-options-grid">
                            <div class="rating-pill"><input type="radio" id="q1_1" name="q1" value="1" required><label for="q1_1" class="rating-pill-label">1<span class="sub-text">Poor</span></label></div>
                            <div class="rating-pill"><input type="radio" id="q1_2" name="q1" value="2"><label for="q1_2" class="rating-pill-label">2<span class="sub-text">Fair</span></label></div>
                            <div class="rating-pill"><input type="radio" id="q1_3" name="q1" value="3"><label for="q1_3" class="rating-pill-label">3<span class="sub-text">Good</span></label></div>
                            <div class="rating-pill"><input type="radio" id="q1_4" name="q1" value="4"><label for="q1_4" class="rating-pill-label">4<span class="sub-text">V.Good</span></label></div>
                            <div class="rating-pill"><input type="radio" id="q1_5" name="q1" value="5"><label for="q1_5" class="rating-pill-label">5<span class="sub-text">Excellent</span></label></div>
                        </div>
                    </div>
                </noscript>

                <!-- Section 4: Additional Comments -->
                <div class="form-group" style="margin-top: 1.5rem;">
                    <label for="comments" class="form-label">Additional Comments / Suggestions (Optional)</label>
                    <textarea id="comments" name="comments" class="form-control" rows="3" placeholder="Share any specific feedback, appreciation, or areas of improvement..."></textarea>
                </div>

                <!-- Action Buttons -->
                <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                    <button type="submit" class="btn btn-primary" style="flex: 2; padding: 0.9rem;">
                        🚀 Submit Feedback
                    </button>
                    <button type="reset" class="btn btn-secondary" style="flex: 1; padding: 0.9rem;">
                        🔄 Reset Form
                    </button>
                </div>

            </form>
        </div>

    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; <%= java.time.Year.now() %> Student Feedback Management System. College Mini-Project.</p>
    </footer>

    <!-- Standard Client-Side Script -->
    <script src="js/script.js"></script>

    <!-- React 18 Component for Interactive Rating Cards -->
    <script type="text/babel">
        const questions = [
            { id: "q1", title: "1. Faculty explains concepts clearly" },
            { id: "q2", title: "2. Faculty encourages questions" },
            { id: "q3", title: "3. Faculty completes the syllabus properly" },
            { id: "q4", title: "4. Faculty uses suitable teaching methods" },
            { id: "q5", title: "5. Faculty is punctual and regular" },
            { id: "q6", title: "6. Overall satisfaction" }
        ];

        const ratingLabels = [
            { score: 1, label: "Poor" },
            { score: 2, label: "Fair" },
            { score: 3, label: "Good" },
            { score: 4, label: "V. Good" },
            { score: 5, label: "Excellent" }
        ];

        function RatingQuestionCard({ q, selectedScore, onSelect }) {
            return (
                <div className="rating-question-card" id={"card-" + q.id}>
                    <div className="question-title">
                        {q.title} <span className="required">*</span>
                    </div>
                    <div className="rating-options-grid">
                        {ratingLabels.map((r) => (
                            <div key={r.score} className="rating-pill">
                                <input
                                    type="radio"
                                    id={`${q.id}_${r.score}`}
                                    name={q.id}
                                    value={r.score}
                                    checked={selectedScore === r.score}
                                    onChange={() => onSelect(q.id, r.score)}
                                    required
                                />
                                <label htmlFor={`${q.id}_${r.score}`} className="rating-pill-label">
                                    {r.score}
                                    <span className="sub-text">{r.label}</span>
                                </label>
                            </div>
                        ))}
                    </div>
                </div>
            );
        }

        function FeedbackRatingsApp() {
            const [ratings, setRatings] = React.useState({});

            const handleSelect = (questionId, score) => {
                setRatings(prev => ({ ...prev, [questionId]: score }));
            };

            return (
                <div className="react-ratings-wrapper">
                    {questions.map((q) => (
                        <RatingQuestionCard
                            key={q.id}
                            q={q}
                            selectedScore={ratings[q.id]}
                            onSelect={handleSelect}
                        />
                    ))}
                </div>
            );
        }

        // Mount React Component into container if React is available
        if (window.React && window.ReactDOM && window.ReactDOM.createRoot) {
            try {
                const container = document.getElementById("react-rating-container");
                if (container) {
                    const root = ReactDOM.createRoot(container);
                    root.render(<FeedbackRatingsApp />);
                }
            } catch (err) {
                console.error("React render failed, switching to vanilla fallback:", err);
                renderStaticFallback();
            }
        } else {
            renderStaticFallback();
        }

        // Vanilla JavaScript fallback in case CDN is unreachable (e.g. offline viva exam)
        function renderStaticFallback() {
            const container = document.getElementById("react-rating-container");
            if (!container || container.children.length > 0) return;

            let html = "";
            questions.forEach(q => {
                html += `
                    <div class="rating-question-card" id="card-${q.id}">
                        <div class="question-title">${q.title} <span class="required">*</span></div>
                        <div class="rating-options-grid">
                            ${ratingLabels.map(r => `
                                <div class="rating-pill">
                                    <input type="radio" id="${q.id}_${r.score}" name="${q.id}" value="${r.score}" required>
                                    <label for="${q.id}_${r.score}" class="rating-pill-label">
                                        ${r.score}
                                        <span class="sub-text">${r.label}</span>
                                    </label>
                                </div>
                            `).join('')}
                        </div>
                    </div>
                `;
            });
            container.innerHTML = html;
        }

        // Check fallback after 1 second if CDN took too long
        window.addEventListener("load", function () {
            const container = document.getElementById("react-rating-container");
            if (container && container.children.length === 0) {
                renderStaticFallback();
            }
        });
    </script>

</body>
</html>
