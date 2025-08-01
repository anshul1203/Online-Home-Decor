package com.yash.HomeVibes.services;

import java.util.List;

import com.yash.HomeVibes.entity.Product;

public interface ProductServices {
	public boolean addProduct(Product i);
	public List<Product> getAllProducts();
	public Product getProductById(int pdi);
	public boolean updateProduct(Product i);
	public boolean deleteProduct(int pid);
	public List<Product> getFurnitureProducts();
	public List<Product> getLightingProducts();
	public List<Product> getRugsProducts();
	public List<Product> getWallDecorProducts();

}
