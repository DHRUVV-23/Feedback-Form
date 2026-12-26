package model;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;

/**
 * Model class representing a Student Feedback record.
 * Used to transfer feedback data between Servlets, DAO, and JSP.
 */
public class Feedback {
    private int id;
    private String studentName;
    private String rollNumber;
    private String department;
    private String year;
    private String semester;
    private String subject;
    private String facultyName;
    private int q1Rating;
    private int q2Rating;
    private int q3Rating;
    private int q4Rating;
    private int q5Rating;
    private int q6Rating;
    private String comments;
    private Timestamp submissionDate;

    // Default constructor
    public Feedback() {
    }

    // Parameterized constructor without ID and submissionDate (used when creating new feedback)
    public Feedback(String studentName, String rollNumber, String department, String year, 
                    String semester, String subject, String facultyName, 
                    int q1Rating, int q2Rating, int q3Rating, int q4Rating, int q5Rating, int q6Rating, 
                    String comments) {
        this.studentName = studentName;
        this.rollNumber = rollNumber;
        this.department = department;
        this.year = year;
        this.semester = semester;
        this.subject = subject;
        this.facultyName = facultyName;
        this.q1Rating = q1Rating;
        this.q2Rating = q2Rating;
        this.q3Rating = q3Rating;
        this.q4Rating = q4Rating;
        this.q5Rating = q5Rating;
        this.q6Rating = q6Rating;
        this.comments = comments;
    }

    // Full constructor (used when fetching from database)
    public Feedback(int id, String studentName, String rollNumber, String department, String year, 
                    String semester, String subject, String facultyName, 
                    int q1Rating, int q2Rating, int q3Rating, int q4Rating, int q5Rating, int q6Rating, 
                    String comments, Timestamp submissionDate) {
        this.id = id;
        this.studentName = studentName;
        this.rollNumber = rollNumber;
        this.department = department;
        this.year = year;
        this.semester = semester;
        this.subject = subject;
        this.facultyName = facultyName;
        this.q1Rating = q1Rating;
        this.q2Rating = q2Rating;
        this.q3Rating = q3Rating;
        this.q4Rating = q4Rating;
        this.q5Rating = q5Rating;
        this.q6Rating = q6Rating;
        this.comments = comments;
        this.submissionDate = submissionDate;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getRollNumber() {
        return rollNumber;
    }

    public void setRollNumber(String rollNumber) {
        this.rollNumber = rollNumber;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getYear() {
        return year;
    }

    public void setYear(String year) {
        this.year = year;
    }

    public String getSemester() {
        return semester;
    }

    public void setSemester(String semester) {
        this.semester = semester;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getFacultyName() {
        return facultyName;
    }

    public void setFacultyName(String facultyName) {
        this.facultyName = facultyName;
    }

    public int getQ1Rating() {
        return q1Rating;
    }

    public void setQ1Rating(int q1Rating) {
        this.q1Rating = q1Rating;
    }

    public int getQ2Rating() {
        return q2Rating;
    }

    public void setQ2Rating(int q2Rating) {
        this.q2Rating = q2Rating;
    }

    public int getQ3Rating() {
        return q3Rating;
    }

    public void setQ3Rating(int q3Rating) {
        this.q3Rating = q3Rating;
    }

    public int getQ4Rating() {
        return q4Rating;
    }

    public void setQ4Rating(int q4Rating) {
        this.q4Rating = q4Rating;
    }

    public int getQ5Rating() {
        return q5Rating;
    }

    public void setQ5Rating(int q5Rating) {
        this.q5Rating = q5Rating;
    }

    public int getQ6Rating() {
        return q6Rating;
    }

    public void setQ6Rating(int q6Rating) {
        this.q6Rating = q6Rating;
    }

    public String getComments() {
        return comments;
    }

    public void setComments(String comments) {
        this.comments = comments;
    }

    public Timestamp getSubmissionDate() {
        return submissionDate;
    }

    public void setSubmissionDate(Timestamp submissionDate) {
        this.submissionDate = submissionDate;
    }

    /**
     * Calculates the average rating of questions Q1 to Q6 (rounded to 1 decimal place).
     */
    public double getAverageRating() {
        double total = q1Rating + q2Rating + q3Rating + q4Rating + q5Rating + q6Rating;
        return Math.round((total / 6.0) * 10.0) / 10.0;
    }

    /**
     * Formats the submission timestamp for clean display in JSP.
     */
    public String getFormattedDate() {
        if (submissionDate != null) {
            SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
            return sdf.format(submissionDate);
        }
        return "N/A";
    }

    /**
     * Returns rating description text for a numeric rating.
     */
    public static String getRatingLabel(int rating) {
        switch (rating) {
            case 5: return "Excellent";
            case 4: return "Very Good";
            case 3: return "Good";
            case 2: return "Fair";
            case 1: return "Poor";
            default: return "Not Rated";
        }
    }
}
