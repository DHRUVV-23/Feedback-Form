-- ====================================================================
-- STUDENT FEEDBACK MANAGEMENT SYSTEM
-- Database Setup Script for MySQL
-- College Mini-Project
-- ====================================================================

-- 1. Create the Database
CREATE DATABASE IF NOT EXISTS student_feedback_db;
USE student_feedback_db;

-- 2. Drop existing tables if re-running script (Order matters for constraints)
DROP TABLE IF EXISTS students_feedback;
DROP TABLE IF EXISTS admin;

-- 3. Create Admin Table
-- NOTE: For college demonstration purposes, plain-text password storage is used.
-- In production enterprise systems, password hashing (e.g., BCrypt/Argon2) should be used.
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL
);

-- 4. Create Students Feedback Table
CREATE TABLE students_feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    roll_number VARCHAR(50) NOT NULL,
    department VARCHAR(100) NOT NULL,
    year VARCHAR(20) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    faculty_name VARCHAR(100) NOT NULL,
    q1_rating INT NOT NULL CHECK (q1_rating BETWEEN 1 AND 5), -- Explains concepts clearly
    q2_rating INT NOT NULL CHECK (q2_rating BETWEEN 1 AND 5), -- Encourages questions
    q3_rating INT NOT NULL CHECK (q3_rating BETWEEN 1 AND 5), -- Completes syllabus properly
    q4_rating INT NOT NULL CHECK (q4_rating BETWEEN 1 AND 5), -- Uses suitable teaching methods
    q5_rating INT NOT NULL CHECK (q5_rating BETWEEN 1 AND 5), -- Punctual and regular
    q6_rating INT NOT NULL CHECK (q6_rating BETWEEN 1 AND 5), -- Overall satisfaction
    comments TEXT,
    submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Insert Default Administrator Account for Viva Demonstration
-- Username: admin
-- Password: admin123
INSERT INTO admin (username, password) VALUES 
('admin', 'admin123');

-- 6. Insert Sample Feedback Records (For Viva Demonstration & Testing)
INSERT INTO students_feedback 
(student_name, roll_number, department, year, semester, subject, faculty_name, q1_rating, q2_rating, q3_rating, q4_rating, q5_rating, q6_rating, comments, submission_date) 
VALUES 
('Aarav Sharma', 'CS202301', 'Computer Science & Engineering', '3rd Year', 'Semester 5', 'Database Management Systems', 'Prof. Rajesh Kumar', 5, 4, 5, 5, 4, 5, 'Great practical examples given in every class. Very supportive during lab sessions.', NOW() - INTERVAL 2 DAY),
('Priya Patel', 'IT202315', 'Information Technology', '2nd Year', 'Semester 3', 'Data Structures & Algorithms', 'Dr. Meena Swaminathan', 4, 5, 4, 4, 5, 4, 'Encourages student discussions and clears doubts patiently.', NOW() - INTERVAL 1 DAY),
('Rohan Verma', 'CS202344', 'Computer Science & Engineering', '3rd Year', 'Semester 5', 'Operating Systems', 'Prof. Suresh Nair', 3, 3, 4, 3, 4, 3, 'Covers syllabus on time. Would love more interactive coding assignments.', NOW() - INTERVAL 4 HOUR);

-- Verify records
SELECT * FROM admin;
SELECT * FROM students_feedback;
