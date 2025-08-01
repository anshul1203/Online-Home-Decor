package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.yash.HomeVibes.daoImpl.cartDaoImpl;
import com.yash.HomeVibes.entity.cart;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class addToCartServlet
 * Handles the logic to add a product to the user's shopping cart.
 * This servlet responds to both GET and POST requests, forwarding GET to POST.
 * 
 * Request parameters expected:
 * - userid: the ID of the user adding the item
 * - productid: the ID of the product to be added
 * - quantity: the amount of the product to add
 * 
 * On failure or success, redirects to viewProduct.jsp with appropriate session messages.
 */
@WebServlet("/addToCart")
public class addToCartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
     * Default constructor
     */
	public addToCartServlet() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		doPost(req, res);
	}

	/**
     * Handles HTTP GET requests by forwarding them to doPost method.
     * This approach ensures consistency in request handling.
     * 
     * @param req  HttpServletRequest object containing client request
     * @param res  HttpServletResponse object for the response
     * @throws ServletException in case of Servlet errors
     * @throws IOException in case of IO errors
     */
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		try {
            // Retrieve parameters from request
			String useridStr = req.getParameter("userid");
			String productidStr = req.getParameter("productid");
			String qty = req.getParameter("quantity");

            // Debug logs for received parameters
			System.out.println("user ID: " + useridStr);
			System.out.println("product ID: " + productidStr);
			System.out.println("Quantity: " + qty);
			
            // Validate required parameters
			if (productidStr == null || useridStr == null) {
				HttpSession session = req.getSession();
				session.setAttribute("failMesg", "Missing required parameters!");
				res.sendRedirect("viewProduct.jsp");
				return;
			}
			
            // Parse parameters to integers
			int userid = Integer.parseInt(useridStr);
			int productid = Integer.parseInt(productidStr);
			int quantity = Integer.parseInt(qty);

            // Initialize DAO with database connection
			cartDaoImpl cdi = new cartDaoImpl(dbconnect.getConn());
			HttpSession session = req.getSession();

			// Check if the product is already in cart for this user with the specified quantity	
			if (cdi.isProductInCart(userid, productid, quantity)) {
				session.setAttribute("alreadyAddedMesg", "Product is already in your cart!");
				res.sendRedirect("viewProduct.jsp");
				return;
			}
			// Add product to cart
			cart c = new cart(userid, productid, quantity);
			boolean v = cdi.addTocart(c);

			if (v) {
				// session.setAttribute("succMesg", "Added Successfully!");
				res.sendRedirect("viewProduct.jsp");
			} else {
				session.setAttribute("failMesg", "Failed to add item to cart!");
				res.sendRedirect("viewProduct.jsp");
			}
		} catch (NumberFormatException e) {
			HttpSession session = req.getSession();
			session.setAttribute("failMesg", "Invalid product or user ID!");
			res.sendRedirect("viewProduct.jsp");
		} catch (Exception e) {
			e.printStackTrace();
			HttpSession session = req.getSession();
			session.setAttribute("failMesg", "An error occurred while adding product!");
			res.sendRedirect("viewProduct.jsp");
		}
	}
}
