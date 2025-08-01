package com.yash.HomeVibes.dao;

import java.util.List;

import com.yash.HomeVibes.entity.Product;
import com.yash.HomeVibes.entity.cart;

/**
 * DAO interface for handling shopping cart related operations.
 * Provides methods to add, remove, update and retrieve products in a user's cart.
 */

public interface cartDao {
	public boolean addTocart(cart c);
	public boolean isProductInCart(int userid, int productid, int quantity);
	public boolean removeFromCart(int userid, int productid);
	public List<Product> getAllCartProducts(int userid);
	public boolean clearCart(int userid);
	public boolean updateCartQuantity(int userid, int productid, int quantityToAdd);
}
