package com.yash.HomeVibes.services;

import java.util.List;

import com.yash.HomeVibes.entity.Product;
import com.yash.HomeVibes.entity.cart;

public interface CartServices {
	public boolean addTocart(cart c);
	public boolean isProductInCart(int userid, int productid, int quantity);
	public boolean removeFromCart(int userid, int productid);
	public List<Product> getAllCartProducts(int userid);
	public boolean clearCart(int userid);
	public boolean updateCartQuantity(int userid, int productid, int quantityToAdd);

}
