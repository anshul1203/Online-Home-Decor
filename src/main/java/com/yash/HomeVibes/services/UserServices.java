package com.yash.HomeVibes.services;

import java.util.List;

import com.yash.HomeVibes.entity.user;

public interface UserServices {
	public boolean userRegister(user u);
	public user loginUser(String e,String p);
	public boolean isUserExist(String email);
	public List<user> getAllUsers();

}
