package com.yash.HomeVibes.entity;

import javax.servlet.http.Part;

/**
 * Represents a product in the HomeVibes application.
 * Contains product details such as product_name, price, quantity, description, image, category, and image data in bytes.
 */
public class Product {
	private int idproducts;
	private String product_name;
	private String price;
	private String quantity;	
	private String description;
	private Part image;
	private String category;
	private byte[] itemimgData;

	public byte[] getItemimgData() {
		return itemimgData;
	}

	public void setItemimgData(byte[] itemimgData) {
		this.itemimgData = itemimgData;
	}

	/**
     * Default constructor for Product.
     */
	public Product() {
		super();
	}
	
	/**
     * Constructs a Product with specified details.
     *
     * @param product_name The name of the product.
     * @param price        The price of the product.
     * @param quantity     The quantity of the product.
     * @param description  The description of the product.
     * @param image        The image uploaded for the product.
     * @param category     The category of the product.
     */
	public Product(String product_name, String price, String quantity, String description, Part image, String category) {
		super();
		this.product_name = product_name;
		this.price = price;
		this.quantity = quantity;
		this.description = description;
		this.image = image;
		this.category = category;
	}
	
	public int getIdproducts() {
		return idproducts;
	}
	public void setIdproducts(int idproducts) {
		this.idproducts = idproducts;
	}
	public String getProduct_name() {
		return product_name;
	}
	public void setProduct_name(String product_name) {
		this.product_name = product_name;
	}
	public String getPrice() {
		return price;
	}
	public void setPrice(String price) {
		this.price = price;
	}
	public String getQuantity() {
		return quantity;
	}
	public void setQuantity(String quantity) {
		this.quantity = quantity;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}	
	public Part getImage() {
		return image;
	}
	public void setImage(Part image) {
		this.image = image;
	}
	
	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	/**
     * Returns a string representation of the product.
     *
     * @return a string containing all product details except image data.
     */
	@Override
	public String toString() {
		return "Item [idproducts=" + idproducts + ", product_name=" + product_name + ", price=" + price + ", quantity=" + quantity + ", description="
				+ description + ", image=" + image + ", category=" + category + "]";
	}

}
