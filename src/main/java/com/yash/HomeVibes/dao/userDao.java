package com.yash.HomeVibes.dao;

import java.util.List;

import com.yash.HomeVibes.entity.user;

/**
 * DAO interface for managing user-related operations.
 * Provides methods for user registration and login.
 */
public interface userDao {
	public boolean userRegister(user u);
	public user loginUser(String e,String p);
	public boolean isUserExist(String email);
	public List<user> getAllUsers();
}