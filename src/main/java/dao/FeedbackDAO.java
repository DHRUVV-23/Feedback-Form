package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Feedback;

/**
 * FeedbackDAO (Data Access Object)
 * 
 * Handles all CRUD operations (Create, Read, Update, Delete) between 
 * the application and MySQL database using JDBC PreparedStatements.
 * 
 * College Viva Tip:
 * We use PreparedStatement instead of Statement to prevent SQL Injection attacks
 * and enable pre-compilation of SQL queries by the database engine.
 */
public class FeedbackDAO {

    /**
     * Inserts a new student feedback record into the database.
     * 
     * @param feedback The Feedback model containing student answers and ratings
     * @return true if insert succeeded, false otherwise
     */
    public boolean addFeedback(Feedback feedback) {
        String sql = "INSERT INTO students_feedback (" +
                     "student_name, roll_number, department, year, semester, " +
                     "subject, faculty_name, q1_rating, q2_rating, q3_rating, " +
                     "q4_rating, q5_rating, q6_rating, comments" +
                     ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // Bind values to the '?' placeholders
            ps.setString(1, feedback.getStudentName());
            ps.setString(2, feedback.getRollNumber());
            ps.setString(3, feedback.getDepartment());
            ps.setString(4, feedback.getYear());
            ps.setString(5, feedback.getSemester());
            ps.setString(6, feedback.getSubject());
            ps.setString(7, feedback.getFacultyName());
            ps.setInt(8, feedback.getQ1Rating());
            ps.setInt(9, feedback.getQ2Rating());
            ps.setInt(10, feedback.getQ3Rating());
            ps.setInt(11, feedback.getQ4Rating());
            ps.setInt(12, feedback.getQ5Rating());
            ps.setInt(13, feedback.getQ6Rating());
            ps.setString(14, feedback.getComments());

            // executeUpdate returns the number of rows affected
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Retrieves all feedback records from the database, ordered from newest to oldest.
     * 
     * @return List of Feedback objects
     */
    public List<Feedback> getAllFeedback() {
        List<Feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT * FROM students_feedback ORDER BY submission_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Feedback fb = new Feedback();
                fb.setId(rs.getInt("id"));
                fb.setStudentName(rs.getString("student_name"));
                fb.setRollNumber(rs.getString("roll_number"));
                fb.setDepartment(rs.getString("department"));
                fb.setYear(rs.getString("year"));
                fb.setSemester(rs.getString("semester"));
                fb.setSubject(rs.getString("subject"));
                fb.setFacultyName(rs.getString("faculty_name"));
                fb.setQ1Rating(rs.getInt("q1_rating"));
                fb.setQ2Rating(rs.getInt("q2_rating"));
                fb.setQ3Rating(rs.getInt("q3_rating"));
                fb.setQ4Rating(rs.getInt("q4_rating"));
                fb.setQ5Rating(rs.getInt("q5_rating"));
                fb.setQ6Rating(rs.getInt("q6_rating"));
                fb.setComments(rs.getString("comments"));
                fb.setSubmissionDate(rs.getTimestamp("submission_date"));

                feedbackList.add(fb);
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return feedbackList;
    }

    /**
     * Retrieves a single feedback record by its primary key ID.
     */
    public Feedback getFeedbackById(int id) {
        String sql = "SELECT * FROM students_feedback WHERE id = ?";
        Feedback fb = null;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    fb = new Feedback();
                    fb.setId(rs.getInt("id"));
                    fb.setStudentName(rs.getString("student_name"));
                    fb.setRollNumber(rs.getString("roll_number"));
                    fb.setDepartment(rs.getString("department"));
                    fb.setYear(rs.getString("year"));
                    fb.setSemester(rs.getString("semester"));
                    fb.setSubject(rs.getString("subject"));
                    fb.setFacultyName(rs.getString("faculty_name"));
                    fb.setQ1Rating(rs.getInt("q1_rating"));
                    fb.setQ2Rating(rs.getInt("q2_rating"));
                    fb.setQ3Rating(rs.getInt("q3_rating"));
                    fb.setQ4Rating(rs.getInt("q4_rating"));
                    fb.setQ5Rating(rs.getInt("q5_rating"));
                    fb.setQ6Rating(rs.getInt("q6_rating"));
                    fb.setComments(rs.getString("comments"));
                    fb.setSubmissionDate(rs.getTimestamp("submission_date"));
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return fb;
    }

    /**
     * Deletes a feedback record by ID.
     * 
     * @param id The primary key of the feedback to delete
     * @return true if deleted, false otherwise
     */
    public boolean deleteFeedback(int id) {
        String sql = "DELETE FROM students_feedback WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Validates administrator credentials against the MySQL database.
     * 
     * @param username The entered username
     * @param password The entered password
     * @return true if credentials match, false otherwise
     */
    public boolean validateAdmin(String username, String password) {
        String sql = "SELECT id FROM admin WHERE username = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // If record exists, login is valid
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Counts the total number of feedback records stored in MySQL.
     * 
     * @return Total count of submissions
     */
    public int getTotalFeedbackCount() {
        String sql = "SELECT COUNT(*) FROM students_feedback";

        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    /**
     * Calculates the overall average rating across all feedback submissions.
     * 
     * @return Average rating (1.0 - 5.0) rounded to 1 decimal place
     */
    public double getOverallAverageRating() {
        String sql = "SELECT AVG((q1_rating + q2_rating + q3_rating + q4_rating + q5_rating + q6_rating) / 6.0) " +
                     "FROM students_feedback";

        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) {
                double avg = rs.getDouble(1);
                return Math.round(avg * 10.0) / 10.0;
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return 0.0;
    }
}
