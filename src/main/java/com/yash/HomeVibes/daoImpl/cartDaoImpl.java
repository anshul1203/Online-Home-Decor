package com.yash.HomeVibes.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.yash.HomeVibes.entity.Product;
import com.yash.HomeVibes.entity.cart;

/**
 * Implementation of cart DAO for handling shopping cart operations with
 * database.
 */
public class cartDaoImpl {
	private Connection conn;

	/**
	 * Constructs the cart DAO implementation with a database connection.
	 */
	public cartDaoImpl(Connection conn) {
		this.conn = conn;
	}

	/**
	 * Adds a product to the user's cart.
	 */
	public boolean addTocart(cart c) {
		boolean result = false;
		String query = "INSERT INTO cart (userid, productid, quantity) VALUES (?, ?, ?)";

		try (PreparedStatement ps = conn.prepareStatement(query)) {
			ps.setInt(1, c.getUserid());
			ps.setInt(2, c.getProductid());
			ps.setInt(3, c.getQuantity());

			int rows = ps.executeUpdate();
			result = rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}

	/**
	 * Checks if a specific product is already present in a user's cart.
	 */
	public boolean isProductInCart(int userid, int productid, int quantity) {
		boolean exists = false;
		String query = "SELECT COUNT(*) FROM cart WHERE userid = ? AND productid = ? ";

		try (PreparedStatement ps = conn.prepareStatement(query)) {
			ps.setInt(1, userid);
			ps.setInt(2, productid);

			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				exists = rs.getInt(1) > 0;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return exists;
	}

	/**
	 * Removes product from a user's cart.
	 */
	public boolean removeFromCart(int userid, int productid) {
		boolean result = false;
		String query = "DELETE FROM cart WHERE userid = ? AND productid = ?";

		try (PreparedStatement ps = conn.prepareStatement(query)) {
			ps.setInt(1, userid);
			ps.setInt(2, productid);

			int rows = ps.executeUpdate();
			result = rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}

	/**
	 * Retrieves all products currently present in a user's cart along with their
	 * quantities.
	 */
	public List<Product> getAllCartProducts(int userid) {
		List<Product> list = new ArrayList<>();
		try {
			// Modified query to join with cart table and get cart quantity
			String query = "SELECT p.*, c.quantity as cart_quantity FROM products p "
					+ "INNER JOIN cart c ON p.idproducts = c.productid " + "WHERE c.userid = ?";
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, userid);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Product item = new Product();
				item.setIdproducts(rs.getInt("idproducts"));
				item.setProduct_name(rs.getString("product_name"));
				item.setPrice(rs.getString("price"));
				// Use cart quantity instead of product quantity
				item.setQuantity(rs.getString("cart_quantity"));
				item.setDescription(rs.getString("description"));
				item.setItemimgData(rs.getBytes("image"));
				item.setCategory(rs.getString("category"));
				list.add(item);
			}
			rs.close();
			ps.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	/**
	 * Clears all products from a user's cart.
	 */
	public boolean clearCart(int userid) {
		boolean f = false;
		try {
			String sql = "DELETE FROM cart WHERE userid = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, userid);

			int i = ps.executeUpdate();
			if (i > 0) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	/**
	 * Updates the quantity of a specific product in the user's cart by adding the
	 * specified amount.
	 */
	public boolean updateCartQuantity(int userid, int productid, int quantityToAdd) {
		boolean result = false;
		String selectQuery = "SELECT quantity FROM cart WHERE userid = ? AND productid = ?";
		String updateQuery = "UPDATE cart SET quantity = ? WHERE userid = ? AND productid = ?";

		try {
			PreparedStatement psSelect = conn.prepareStatement(selectQuery);
			psSelect.setInt(1, userid);
			psSelect.setInt(2, productid);
			ResultSet rs = psSelect.executeQuery();

			int currentQuantity = 0;
			if (rs.next()) {
				currentQuantity = rs.getInt("quantity");
			}
			rs.close();
			psSelect.close();

			int newQuantity = currentQuantity + quantityToAdd;

			PreparedStatement psUpdate = conn.prepareStatement(updateQuery);
			psUpdate.setInt(1, newQuantity);
			psUpdate.setInt(2, userid);
			psUpdate.setInt(3, productid);

			int rows = psUpdate.executeUpdate();
			if (rows > 0) {
				result = true;
			}
			psUpdate.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return result;
	}

}
