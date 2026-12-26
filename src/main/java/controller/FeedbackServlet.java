package controller;

import dao.FeedbackDAO;
import model.Feedback;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * FeedbackServlet
 * 
 * Controller responsible for processing student feedback submissions.
 * Validates inputs, creates a Feedback model instance, and persists it via FeedbackDAO.
 */
@WebServlet(name = "FeedbackServlet", urlPatterns = {"/FeedbackServlet", "/submit-feedback"})
public class FeedbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Direct GET requests to the feedback form
        response.sendRedirect(request.getContextPath() + "/feedback.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Set request character encoding for text inputs
        request.setCharacterEncoding("UTF-8");

        // Step 1: Retrieve form parameters
        String studentName = request.getParameter("studentName");
        String rollNumber = request.getParameter("rollNumber");
        String department = request.getParameter("department");
        String year = request.getParameter("year");
        String semester = request.getParameter("semester");
        String subject = request.getParameter("subject");
        String facultyName = request.getParameter("facultyName");

        String q1Str = request.getParameter("q1");
        String q2Str = request.getParameter("q2");
        String q3Str = request.getParameter("q3");
        String q4Str = request.getParameter("q4");
        String q5Str = request.getParameter("q5");
        String q6Str = request.getParameter("q6");
        String comments = request.getParameter("comments");

        // Step 2: Server-side validation
        if (isNullOrEmpty(studentName) || isNullOrEmpty(rollNumber) || 
            isNullOrEmpty(department) || isNullOrEmpty(year) || 
            isNullOrEmpty(semester) || isNullOrEmpty(subject) || 
            isNullOrEmpty(facultyName) || 
            isNullOrEmpty(q1Str) || isNullOrEmpty(q2Str) || 
            isNullOrEmpty(q3Str) || isNullOrEmpty(q4Str) || 
            isNullOrEmpty(q5Str) || isNullOrEmpty(q6Str)) {

            request.setAttribute("errorMessage", "All required fields and ratings must be completed.");
            request.getRequestDispatcher("feedback.jsp").forward(request, response);
            return;
        }

        // Parse integer ratings
        int q1, q2, q3, q4, q5, q6;
        try {
            q1 = Integer.parseInt(q1Str);
            q2 = Integer.parseInt(q2Str);
            q3 = Integer.parseInt(q3Str);
            q4 = Integer.parseInt(q4Str);
            q5 = Integer.parseInt(q5Str);
            q6 = Integer.parseInt(q6Str);
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid rating values received.");
            request.getRequestDispatcher("feedback.jsp").forward(request, response);
            return;
        }

        // Step 3: Populate Model
        Feedback feedback = new Feedback(
            studentName.trim(), 
            rollNumber.trim().toUpperCase(), 
            department.trim(), 
            year.trim(), 
            semester.trim(), 
            subject.trim(), 
            facultyName.trim(), 
            q1, q2, q3, q4, q5, q6, 
            comments != null ? comments.trim() : ""
        );

        // Step 4: Persist via DAO
        boolean isInserted = feedbackDAO.addFeedback(feedback);

        // Step 5: Forward based on result
        if (isInserted) {
            // Forward confirmation details to success.jsp
            request.setAttribute("feedback", feedback);
            request.getRequestDispatcher("success.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Database error occurred while submitting feedback. Please check MySQL connection.");
            request.getRequestDispatcher("feedback.jsp").forward(request, response);
        }
    }

    private boolean isNullOrEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }
}
