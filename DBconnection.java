package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnection {
	private static Connection connection;

	private DBconnection() {

	}

	public static Connection getDBonnection() {
		if (connection == null) {
			try {
				System.out.println("DB connection request");
				Class.forName("com.mysql.cj.jdbc.Driver");
				
				connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/taskmanagementdb", "root",
						"root");
				System.out.println("connection success!!!!!!!!!!!!");
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return connection;
	}
}
