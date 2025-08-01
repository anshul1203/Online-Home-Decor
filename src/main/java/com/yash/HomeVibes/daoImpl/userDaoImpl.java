package com.yash.HomeVibes.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.yash.HomeVibes.entity.user;
import com.yash.HomeVibes.dao.userDao;

/**
 * Implementation of the userDao interface for performing user-related database operations.
 */
public class userDaoImpl implements userDao {
	private Connection conn;
	
	/**
     * Constructs a userDaoImpl with the provided database Connection.
     */
	public userDaoImpl(Connection conn) {
		super();
		this.conn = conn;
	}
	
	/**
     * Registers a new user by inserting their details into the database.
     */
	public boolean userRegister(user u)
	{
		boolean f=false;
		try {
			String sql="insert into user(fname,lname,email,password,role)values(?,?,?,?,?)";
			PreparedStatement ps= conn.prepareStatement(sql);
			ps.setString(1, u.getFname());
			ps.setString(2, u.getLname());
			ps.setString(3, u.getEmail());
			ps.setString(4, u.getPassword());
			ps.setString(5, u.getRole());
			
			int i=ps.executeUpdate();
			if(i==1)
			{
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	/**
     * Authenticates a user based on email and password.
     */
	public user loginUser(String e,String p)
	{
		user user=null;
		try {
			String sql="Select * from user where email=? and password=?";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1,e);
			ps.setString(2, p);
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next())
			{
				user=new user();
				user.setId(rs.getInt(1));
				user.setFname(rs.getString(2));
				user.setLname(rs.getString(3));
				user.setEmail(rs.getString(4));
				user.setPassword(rs.getString(5));
				user.setRole(rs.getString(6));
			}
			
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return user;
	}
	
	/**
     * Checks whether a user with the given email already exists in the database.
     */
	public boolean isUserExist(String email) {
			boolean exists = false;
			try {
				String query = "SELECT * FROM user WHERE email = ?";
				PreparedStatement ps = conn.prepareStatement(query);
				ps.setString(1, email);
				ResultSet rs = ps.executeQuery();
				if (rs.next()) {
					exists = true;
				}
				rs.close();
				ps.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
			return exists;
		}

	/**
     * Retrieves all users present in the database.
     */
	public List<user> getAllUsers() {
		
		List<user> user = new ArrayList<user>();
		
		try {
			
			String query = "select * from user";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				user u = new user();
				u.setId(rs.getInt(1));
				u.setFname(rs.getString(2));
				u.setLname(rs.getString(3));
				u.setEmail(rs.getString(4));
				u.setPassword(rs.getString(5));
				u.setRole(rs.getString(6));
				user.add(u);
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return user;
	}
}
