package com.yash.HomeVibes.util;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Utility class to manage database connections. Provides a static method to
 * obtain a Connection object to the MySQL database.
 * 
 * Uses JDBC to connect to the "HomeVibes" database with username "root" and
 * password "root". The connection is established using the MySQL Connector/J
 * driver.
 */
public class dbconnect {

	/**
	 * A single Connection instance used throughout the application.
	 */
	private static Connection conn;

	/**
	 * Returns a Connection object to the database. If the connection is not already
	 * created, it loads the JDBC driver and establishes the connection.
	 * 
	 * @return A Connection object to the MySQL "HomeVibes" database, or null if
	 *         connection fails.
	 */
	public static Connection getConn() {
		try {
			// Load MySQL JDBC driver
			Class.forName("com.mysql.cj.jdbc.Driver");

			// Establish and assign the database connection
			conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/HomeVibes", "root", "root");
		} catch (Exception e) {
			// Print stack trace if any error occurs during loading driver or connecting
			e.printStackTrace();
		}
		return conn;
	}
}
