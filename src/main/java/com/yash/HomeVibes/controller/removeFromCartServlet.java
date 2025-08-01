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
 * Servlet implementation class removeFromCartServlet
 * 
 * Handles the removal of a specific product from a user's shopping cart.
 * Supports both GET and POST requests; GET requests are forwarded to POST.
 * 
 * Expected request parameters:
 * - userid: the ID of the user whose cart is being modified
 * - productid: the ID of the product to be removed from the cart
 * 
 * On success or failure, redirects to "viewProduct.jsp" with appropriate session messages.
 */
@WebServlet("/removeFromCart")
public class removeFromCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * Default constructor.
     */
    public removeFromCartServlet() {
        super();
    }

    /**
     * Handles HTTP GET requests by forwarding to doPost for consistent processing.
     * 
     * @param req  HttpServletRequest containing the request parameters
     * @param res  HttpServletResponse for sending redirects
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an I/O error occurs while handling the request
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doPost(req, res);
    }

    /**
     * Handles HTTP POST requests to remove a product from the user's cart.
     * Validates and parses parameters, invokes the DAO to remove the item,
     * and sets session messages based on the outcome.
     * 
     * @param req  HttpServletRequest containing request parameters
     * @param res  HttpServletResponse for sending redirects
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an input/output error occurs
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            // Retrieve user ID and product ID parameters
            String useridStr = req.getParameter("userid");
            String productidStr = req.getParameter("productid");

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

            // Initialize the DAO with database connection
            cartDaoImpl cdi = new cartDaoImpl(dbconnect.getConn());
            HttpSession session = req.getSession();

            // Attempt to remove the product from the user's cart
            boolean removed = cdi.removeFromCart(userid, productid);

            if (removed) {
                // Success case - optionally set a success message
                // session.setAttribute("removedMesg", "Item removed from cart!");
                res.sendRedirect("viewProduct.jsp");
            } else {
                // Failure case - optionally set a failure message
                // session.setAttribute("failMesg", "Failed to remove item from cart!");
                res.sendRedirect("viewProduct.jsp");
            }

        } catch (NumberFormatException e) {
            // Handle invalid number format for parameters
            HttpSession session = req.getSession();
            session.setAttribute("failMesg", "Invalid product or user ID!");
            res.sendRedirect("viewProduct.jsp");

        } catch (Exception e) {
            // Handle any other exceptions and log stack trace
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("failMesg", "An error occurred while removing item!");
            res.sendRedirect("viewProduct.jsp");
        }
    }
}
