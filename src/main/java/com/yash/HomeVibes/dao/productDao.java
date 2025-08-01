package com.yash.HomeVibes.dao;

import java.util.List;

import com.yash.HomeVibes.entity.Product;

/**
 * DAO interface for managing product-related operations.
 * Provides methods to add, retrieve, update and delete products by category.
 */

public interface productDao {
  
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
