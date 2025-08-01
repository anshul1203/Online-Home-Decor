package com.yash.HomeVibes.entity;

/**
 * Represents a user entity in the HomeVibes application. Stores user details
 * such as id, first name, last name, email, password, and role.
 */
public class user {
	private int id;
	private String fname;
	private String lname;
	private String email;
	private String password;
	private String role;

	public user() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * Constructs a user with the specified details.
	 *
	 * @param fname    The first name of the user.
	 * @param lname    The last name of the user.
	 * @param email    The email address of the user.
	 * @param password The password of the user.
	 * @param role     The role assigned to the user.
	 */
	public user(String fname, String lname, String email, String password, String role) {
		super();
		this.fname = fname;
		this.lname = lname;
		this.email = email;
		this.password = password;
		this.role = role;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFname() {
		return fname;
	}

	public void setFname(String fname) {
		this.fname = fname;
	}

	public String getLname() {
		return lname;
	}

	public void setLname(String lname) {
		this.lname = lname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	/**
	 * Returns a string representation of the user object.
	 *
	 * @return a string containing all user details.
	 */
	@Override
	public String toString() {
		return "User [id=" + id + ", fname=" + fname + ", lname=" + lname + ", email=" + email + ", password="
				+ password + ", role=" + role + "]";
	}

}
