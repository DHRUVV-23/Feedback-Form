/**
 * Student Feedback Management System - JavaScript Helper
 * Handles client-side form validation, dynamic semester dropdowns, and admin interactions.
 */

document.addEventListener("DOMContentLoaded", function () {
    
    // -------------------------------------------------------------
    // 1. Dynamic Semester Filter Based on Selected Year
    // -------------------------------------------------------------
    const yearSelect = document.getElementById("year");
    const semesterSelect = document.getElementById("semester");

    if (yearSelect && semesterSelect) {
        const semesterMapping = {
            "1st Year": ["Semester 1", "Semester 2"],
            "2nd Year": ["Semester 3", "Semester 4"],
            "3rd Year": ["Semester 5", "Semester 6"],
            "4th Year": ["Semester 7", "Semester 8"]
        };

        yearSelect.addEventListener("change", function () {
            const selectedYear = this.value;
            semesterSelect.innerHTML = '<option value="">-- Select Semester --</option>';

            if (selectedYear && semesterMapping[selectedYear]) {
                semesterMapping[selectedYear].forEach(function (sem) {
                    const opt = document.createElement("option");
                    opt.value = sem;
                    opt.textContent = sem;
                    semesterSelect.appendChild(opt);
                });
            }
        });
    }

    // -------------------------------------------------------------
    // 2. Feedback Form Client-Side Validation
    // -------------------------------------------------------------
    const feedbackForm = document.getElementById("feedbackForm");
    if (feedbackForm) {
        feedbackForm.addEventListener("submit", function (e) {
            const studentName = document.getElementById("studentName").value.trim();
            const rollNumber = document.getElementById("rollNumber").value.trim();
            const department = document.getElementById("department").value.trim();
            const year = document.getElementById("year").value.trim();
            const semester = document.getElementById("semester").value.trim();
            const subject = document.getElementById("subject").value.trim();
            const facultyName = document.getElementById("facultyName").value.trim();

            if (!studentName || !rollNumber || !department || !year || !semester || !subject || !facultyName) {
                alert("Please fill in all student and course details.");
                e.preventDefault();
                return false;
            }

            // Verify all 6 ratings are selected
            for (let i = 1; i <= 6; i++) {
                const ratingSelected = document.querySelector('input[name="q' + i + '"]:checked');
                if (!ratingSelected) {
                    alert("Please select a rating for Question " + i + " before submitting.");
                    // Scroll to question card
                    const qCard = document.getElementById("card-q" + i);
                    if (qCard) {
                        qCard.scrollIntoView({ behavior: "smooth", block: "center" });
                        qCard.style.borderColor = "#dc2626";
                        setTimeout(() => qCard.style.borderColor = "", 2500);
                    }
                    e.preventDefault();
                    return false;
                }
            }

            return true;
        });

        // Reset button confirmation & cleanup
        feedbackForm.addEventListener("reset", function () {
            // Give browser time to clear values, then reset styling
            setTimeout(() => {
                document.querySelectorAll(".rating-question-card").forEach(c => c.style.borderColor = "");
            }, 100);
        });
    }

    // -------------------------------------------------------------
    // 3. Admin Dashboard Live Search Filter
    // -------------------------------------------------------------
    const searchInput = document.getElementById("tableSearch");
    if (searchInput) {
        searchInput.addEventListener("keyup", function () {
            const filter = this.value.toLowerCase();
            const rows = document.querySelectorAll("#feedbackTableBody tr");

            rows.forEach(function (row) {
                const text = row.textContent.toLowerCase();
                if (text.includes(filter)) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }
            });
        });
    }
});

// -------------------------------------------------------------
// 4. Modal Helpers for Viewing Detailed Feedback
// -------------------------------------------------------------
function openFeedbackModal(id, name, roll, dept, yearSem, subject, faculty, q1, q2, q3, q4, q5, q6, comments, date) {
    const modal = document.getElementById("feedbackModal");
    if (!modal) return;

    document.getElementById("modalStudentName").textContent = name + " (" + roll + ")";
    document.getElementById("modalCourse").textContent = subject + " | " + faculty;
    document.getElementById("modalDept").textContent = dept + " (" + yearSem + ")";
    document.getElementById("modalDate").textContent = date;
    
    // Ratings
    document.getElementById("modalQ1").textContent = q1 + "/5 - " + getRatingLabel(q1);
    document.getElementById("modalQ2").textContent = q2 + "/5 - " + getRatingLabel(q2);
    document.getElementById("modalQ3").textContent = q3 + "/5 - " + getRatingLabel(q3);
    document.getElementById("modalQ4").textContent = q4 + "/5 - " + getRatingLabel(q4);
    document.getElementById("modalQ5").textContent = q5 + "/5 - " + getRatingLabel(q5);
    document.getElementById("modalQ6").textContent = q6 + "/5 - " + getRatingLabel(q6);
    
    const avg = ((parseInt(q1) + parseInt(q2) + parseInt(q3) + parseInt(q4) + parseInt(q5) + parseInt(q6)) / 6.0).toFixed(1);
    document.getElementById("modalAvg").textContent = avg + " / 5.0";

    document.getElementById("modalComments").textContent = comments && comments.trim() !== "" ? comments : "No additional comments provided.";

    modal.style.display = "flex";
}

function closeFeedbackModal() {
    const modal = document.getElementById("feedbackModal");
    if (modal) {
        modal.style.display = "none";
    }
}

function getRatingLabel(val) {
    const v = parseInt(val);
    switch (v) {
        case 5: return "Excellent";
        case 4: return "Very Good";
        case 3: return "Good";
        case 2: return "Fair";
        case 1: return "Poor";
        default: return "N/A";
    }
}

// Confirm Delete Dialog
function confirmDelete(id, studentName) {
    if (confirm("Are you sure you want to delete feedback #" + id + " submitted by " + studentName + "?")) {
        window.location.href = "DeleteFeedbackServlet?id=" + id;
    }
}
