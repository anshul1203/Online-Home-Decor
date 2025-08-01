package com.yash.HomeVibes.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.yash.HomeVibes.dao.productDao;
import com.yash.HomeVibes.entity.Product;

/**
 * Implementation of productDao interface to manage product data with database operations.
 */
public class productDaoImpl implements productDao {
	private Connection conn;

	/**
     * Constructs a productDaoImpl with the provided database connection.
     */
	public productDaoImpl(Connection conn) {
		super();
		this.conn = conn;
	}

	 /**
     * Adds a new product to the database.
     */
	public boolean addProduct(Product i) {
		boolean v = false;
		try {
			String query = "INSERT INTO products(product_name, price, quantity, description, image, category) VALUES (?, ?, ?, ?, ?,?)";
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setString(1, i.getProduct_name());
			ps.setString(2, i.getPrice());
			ps.setString(3, i.getQuantity());
			ps.setString(4, i.getDescription());

			if (i.getImage() != null) {
				ps.setBinaryStream(5, i.getImage().getInputStream(), (int) i.getImage().getSize());
			} else {
				ps.setNull(5, java.sql.Types.BLOB);
			}
			ps.setString(6, i.getCategory());
			int rowsInserted = ps.executeUpdate();
			if (rowsInserted > 0) {
				v = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return v;
	}

	/**
     * Retrieves all products from the database.
     */
	public List<Product> getAllProducts() {
		List<Product> list = new ArrayList<Product>();
		try {
			String query = "select * from products";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product i = new Product();
				i.setIdproducts(rs.getInt(1));
				i.setProduct_name(rs.getString(2));
				i.setPrice(rs.getString(3));
				i.setQuantity(rs.getString(4));
				i.setDescription(rs.getString(5));
				list.add(i);
				// Get image as byte array
				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					i.setItemimgData(imageBytes);
					i.setCategory(rs.getString(7));
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	 /**
     * Retrieves a product by its unique ID.
     */
	public Product getProductById(int pdi) {
		Product p = new Product();

		try {

			PreparedStatement ps = conn.prepareStatement("select * from products where idproducts=?");
			ps.setInt(1, pdi);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				p.setIdproducts(rs.getInt(1));
				p.setProduct_name(rs.getString(2));
				p.setPrice(rs.getString(3));
				p.setQuantity(rs.getString(4));
				p.setDescription(rs.getString(5));

				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					p.setItemimgData(imageBytes);
				}

				p.setCategory(rs.getString(7));
			}

		} catch (Exception e) {

		}

		return p;
	}
	
	/**
     * Updates an existing product's details in the database.
     * Updates the image only if a new image is provided in the Product object.
     */
	public boolean updateProduct(Product i) {
		boolean v = false;

		try {
			String query;
			PreparedStatement ps;

			if (i.getImage() != null) {
				query = "UPDATE products SET product_name=?, price=?, quantity=?, description=?, image=?, category=? WHERE idproducts=?";
				ps = conn.prepareStatement(query);
				ps.setString(1, i.getProduct_name() != null ? i.getProduct_name() : "");
				ps.setString(2, i.getPrice() != null ? i.getPrice() : "");
				ps.setString(3, i.getQuantity() != null ? i.getQuantity() : "");
				ps.setString(4, i.getDescription() != null ? i.getDescription() : "");
				ps.setBinaryStream(5, i.getImage().getInputStream(), (int) i.getImage().getSize());
				ps.setString(6, i.getCategory() != null ? i.getCategory() : "");
				ps.setInt(7, i.getIdproducts());
			} else {
				// Don't update image if not provided
				query = "UPDATE products SET product_name=?, price=?, quantity=?, description=?, category=? WHERE idproducts=?";
				ps = conn.prepareStatement(query);
				ps.setString(1, i.getProduct_name() != null ? i.getProduct_name() : "");
				ps.setString(2, i.getPrice() != null ? i.getPrice() : "");
				ps.setString(3, i.getQuantity() != null ? i.getQuantity() : "");
				ps.setString(4, i.getDescription() != null ? i.getDescription() : "");
				ps.setString(5, i.getCategory() != null ? i.getCategory() : "");
				ps.setInt(6, i.getIdproducts());
			}

			int rowsUpdated = ps.executeUpdate();
			if (rowsUpdated == 1) {
				v = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return v;
	}

	 /**
     * Deletes a product from the database by its ID.
     */
	public boolean deleteProduct(int pid) {
		boolean f = false;

		try {
			String query = "delete from products where idproducts=?";
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, pid);
			int i = ps.executeUpdate();

			if (i == 1) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}
	
	/**
     * Retrieves all products belongs to the 'furniture' category.
     */
	public List<Product> getFurnitureProducts() {
		List<Product> list = new ArrayList<Product>();
		try {
			String query = "select * from products where Category='furniture'";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product i = new Product();
				i.setIdproducts(rs.getInt(1));
				i.setProduct_name(rs.getString(2));
				i.setPrice(rs.getString(3));
				i.setQuantity(rs.getString(4));
				i.setDescription(rs.getString(5));
				list.add(i);
				// Get image as byte array
				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					i.setItemimgData(imageBytes);
					i.setCategory(rs.getString(7));
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	/**
     * Retrieves all products belongs to the 'lighting' category.
     */
	public List<Product> getLightingProducts() {
		List<Product> list = new ArrayList<Product>();
		try {
			String query = "select * from products where Category='lighting'";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product i = new Product();
				i.setIdproducts(rs.getInt(1));
				i.setProduct_name(rs.getString(2));
				i.setPrice(rs.getString(3));
				i.setQuantity(rs.getString(4));
				i.setDescription(rs.getString(5));
				list.add(i);
				// Get image as byte array
				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					i.setItemimgData(imageBytes);
					i.setCategory(rs.getString(7));
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	/**
     * Retrieves all products belongs to the 'rugs' category.
     */
	public List<Product> getRugsProducts() {
		List<Product> list = new ArrayList<Product>();
		try {
			String query = "select * from products where Category='rugs'";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product i = new Product();
				i.setIdproducts(rs.getInt(1));
				i.setProduct_name(rs.getString(2));
				i.setPrice(rs.getString(3));
				i.setQuantity(rs.getString(4));
				i.setDescription(rs.getString(5));
				list.add(i);
				// Get image as byte array
				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					i.setItemimgData(imageBytes);
					i.setCategory(rs.getString(7));
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	/**
     * Retrieves all products belongs to the 'home decor' category.
     */
	public List<Product> getWallDecorProducts() {
		List<Product> list = new ArrayList<Product>();
		try {
			String query = "select * from products where Category='wall decor'";
			PreparedStatement ps = conn.prepareStatement(query);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product i = new Product();
				i.setIdproducts(rs.getInt(1));
				i.setProduct_name(rs.getString(2));
				i.setPrice(rs.getString(3));
				i.setQuantity(rs.getString(4));
				i.setDescription(rs.getString(5));
				list.add(i);
				// Get image as byte array
				java.sql.Blob blob = rs.getBlob(6);
				if (blob != null) {
					int blobLength = (int) blob.length();
					byte[] imageBytes = blob.getBytes(1, blobLength);
					i.setItemimgData(imageBytes);
					i.setCategory(rs.getString(7));
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}