package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection Utility Class.
 * 
 * Provides a centralized method to establish a connection with the MySQL database
 * using the official MySQL Connector/J JDBC Driver.
 * 
 * College Viva Tip:
 * 1. Class.forName() loads the JDBC driver bytecode into JVM memory.
 * 2. DriverManager.getConnection() creates a socket connection to MySQL on port 3306.
 */
public class DBConnection {

    // Database Connection Parameters
    // NOTE: Change these credentials to match your local MySQL configuration!
    private static final String DB_URL = "jdbc:mysql://localhost:3306/student_feedback_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root"; // Update this with your local MySQL password (e.g., "root" or "admin123" or "")

    // Driver name for MySQL Connector/J 8.x / 9.x
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver";

    /**
     * Obtains a new database connection.
     * 
     * @return Connection object to student_feedback_db
     * @throws ClassNotFoundException if the MySQL JDBC Driver jar is missing
     * @throws SQLException if connection credentials or MySQL server are invalid
     */
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        // Step 1: Load MySQL JDBC Driver
        Class.forName(DRIVER_CLASS);

        // Step 2: Establish and return the database connection
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
