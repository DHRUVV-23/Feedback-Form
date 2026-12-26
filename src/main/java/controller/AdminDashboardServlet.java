package controller;

import dao.FeedbackDAO;
import model.Feedback;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * AdminDashboardServlet
 * 
 * Controller for the Administrator Dashboard.
 * Protected by session check - only authenticated admins can access.
 * Retrieves all feedback records and aggregates metrics for display in admin-dashboard.jsp.
 */
@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/AdminDashboardServlet", "/admin-dashboard"})
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Step 1: Session Security Check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            // Not logged in -> Redirect to login page
            response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
            return;
        }

        // Step 2: Fetch data from MySQL via DAO
        List<Feedback> feedbackList = feedbackDAO.getAllFeedback();
        int totalSubmissions = feedbackDAO.getTotalFeedbackCount();
        double averageRating = feedbackDAO.getOverallAverageRating();

        // Step 3: Attach data to request attributes
        request.setAttribute("feedbackList", feedbackList);
        request.setAttribute("totalSubmissions", totalSubmissions);
        request.setAttribute("averageRating", averageRating);

        // Check if there is an alert message (e.g. after deletion)
        String msg = request.getParameter("msg");
        if ("deleted".equals(msg)) {
            request.setAttribute("successMessage", "Feedback record deleted successfully.");
        }

        // Step 4: Forward to View (admin-dashboard.jsp)
        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
