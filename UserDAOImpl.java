package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.User;
import com.utility.DBconnection;

public class UserDAOImpl implements UserDAO {
	
     boolean status=false;
     
	@Override
	public boolean registerUser(User user) {
		String sql = "insert into users(name,email,password,role) values(?,?,?,?)";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setString(1, user.getName());
			st.setString(2, user.getEmail());
			st.setString(3, user.getPassword());
			st.setString(4, user.getRole());
			int n=st.executeUpdate();
			if(n>0) {
				status=true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public User userLogin(String email, String password) {
		User user=new User();
		String sql = "select * from users where email=? and password=?";
		try {
			Connection con = DBconnection.getDBonnection();
			PreparedStatement st = con.prepareStatement(sql);
			st.setString(2, password);
			st.setString(1, email);
			
			ResultSet rs = st.executeQuery();
			
			if(rs.next()) {
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;
	}

}
