package controller;

import dao.FeedbackDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * AdminLoginServlet
 * 
 * Handles administrator authentication.
 * Verifies credentials against MySQL database and initializes session.
 */
@WebServlet(name = "AdminLoginServlet", urlPatterns = {"/AdminLoginServlet", "/admin-login"})
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // If admin is already logged in, redirect to dashboard
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("adminUser") != null) {
            response.sendRedirect(request.getContextPath() + "/AdminDashboardServlet");
            return;
        }
        request.getRequestDispatcher("admin-login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Simple validation
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and Password cannot be empty.");
            request.getRequestDispatcher("admin-login.jsp").forward(request, response);
            return;
        }

        // Validate against MySQL database
        boolean isValid = feedbackDAO.validateAdmin(username.trim(), password.trim());

        if (isValid) {
            // Create a session for the authenticated admin
            HttpSession session = request.getSession(true);
            session.setAttribute("adminUser", username.trim());
            // Session expires after 30 minutes of inactivity
            session.setMaxInactiveInterval(30 * 60);

            // Redirect to Admin Dashboard
            response.sendRedirect(request.getContextPath() + "/AdminDashboardServlet");
        } else {
            request.setAttribute("errorMessage", "Invalid username or password. Please try again.");
            request.getRequestDispatcher("admin-login.jsp").forward(request, response);
        }
    }
}
