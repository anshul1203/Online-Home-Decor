package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.yash.HomeVibes.daoImpl.cartDaoImpl;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class removeFromFinalCartServlet
 * Handles the removal of a specific product from a user's final cart during checkout or cart review.
 * Supports POST requests to remove the item based on user ID and product ID.
 * 
 * Expected request parameters:
 * - userId: the ID of the user whose cart item is to be removed
 * - productId: the ID of the product to remove from the cart
 * 
 * On success, redirects to 'cart.jsp'.
 * On failure or error, sets appropriate session messages and redirects accordingly.
 */
@WebServlet("/removeFromFinalCart")
public class removeFromFinalCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * Default constructor.
     */
    public removeFromFinalCartServlet() {
        super();
    }

    /**
     * The doGet method is overridden but currently calls the superclass implementation.
     * Normally, GET requests should be forwarded or handled similarly to POST for consistency,
     * but here it is not implemented.
     *
     * @param req  HttpServletRequest object
     * @param res  HttpServletResponse object
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an input or output error occurs
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // By default, calling the parent's doGet which sends HTTP 405 (Method Not Allowed)
        super.doGet(req, res);
    }

    /**
     * Handles HTTP POST requests to remove a product from the final cart for a user.
     * Validates input parameters, invokes the DAO to remove the item,
     * and sets session messages and redirects accordingly.
     * 
     * @param req  HttpServletRequest containing the userId and productId parameters
     * @param res  HttpServletResponse for redirecting the client
     * @throws ServletException if a servlet error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            // Retrieve userId and productId from request parameters
            String useridStr = req.getParameter("userId");
            String productidStr = req.getParameter("productId");

            // Validate presence of required parameters
            if (productidStr == null || useridStr == null) {
                HttpSession session = req.getSession();
                session.setAttribute("failMesg", "Missing required parameters!");
                res.sendRedirect("cart.jsp");
                return;
            }

            // Parse parameters to integers
            int userid = Integer.parseInt(useridStr);
            int productid = Integer.parseInt(productidStr);

            // Initialize DAO with database connection
            cartDaoImpl cdi = new cartDaoImpl(dbconnect.getConn());

            // Attempt to remove the product from the cart
            boolean removed = cdi.removeFromCart(userid, productid);
            HttpSession session = req.getSession();

            if (removed) {
                // Optionally set success message
                // session.setAttribute("removedMesg", "Item removed from cart!");
                res.sendRedirect("cart.jsp");
            } else {
                // Failure to remove item, redirect to product view (may consider redirecting to cart.jsp for consistency)
                // session.setAttribute("failMesg", "Failed to remove item from cart!");
                res.sendRedirect("viewProduct.jsp");
            }

        } catch (NumberFormatException e) {
            // Handle invalid number format for userId or productId
            HttpSession session = req.getSession();
            session.setAttribute("failMesg", "Invalid product or user ID!");
            res.sendRedirect("cart.jsp");

        } catch (Exception e) {
            // Handle unexpected exceptions
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("failMesg", "An error occurred while removing item!");
            res.sendRedirect("cart.jsp");
        }
    }
}
