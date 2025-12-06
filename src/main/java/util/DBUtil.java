package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {

    private static final String URL = "jdbc:mysql://localhost:3306/hospital"; // MySQL DB URL
    private static final String USER = "root"; // MySQL username
    private static final String PASSWORD = "12345"; // MySQL password
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver"; // MySQL driver class

    public static Connection getConnection() throws SQLException {
        Connection conn = null;
        try {
            Class.forName(DRIVER_CLASS);
            System.out.println("Attempting to connect to the MySQL database...");

            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Database connection established.");
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL JDBC Driver not found: " + e.getMessage());
            throw new SQLException("MySQL JDBC Driver not found", e);
        } catch (SQLException e) {
            System.err.println("Error connecting to the database: " + e.getMessage());
            throw e;
        }
        return conn;
    }
}
