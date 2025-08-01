package com.yash.HomeVibes.entity;

/**
 * Represents a shopping cart item belonging to a user.
 * Contains information about the idcart, userid, productid, and quantity of the product.
 */
public class cart {
	private int idcart;
	private int userid;
	private int productid;
	private int quantity;
	
	/**
     * Constructs a cart item with the specified user ID, product ID, and quantity.
     *
     * @param userid    The ID of the user who owns the cart.
     * @param productid The ID of the product added to the cart.
     * @param quantity  The quantity of the product.
     */
	public cart(int userid, int productid, int quantity) {
		super();
		this.userid = userid;
		this.productid = productid;
		this.quantity = quantity;
	}

	/**
     * Gets the unique identifier of the cart item.
     *
     * @return The cart item ID.
     */
	public int getIdcart() {
		return idcart;
	}

	public void setIdcart(int idcart) {
		this.idcart = idcart;
	}

	public int getUserid() {
		return userid;
	}

	public void setUserid(int userid) {
		this.userid = userid;
	}

	public int getProductid() {
		return productid;
	}

	public void setProductid(int productid) {
		this.productid = productid;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	
	/**
     * Returns a string representation of the cart item.
     *
     * @return A string containing the cart ID, user ID, product ID, and quantity.
     */
	@Override
	public String toString() {
		return "Cart [idcart=" + idcart + ", userid=" + userid + ", productid=" + productid + ", quantity=" + quantity
				+ "]";
	}
	

}
