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
 * Servlet implementation class clearCartServlet
 * Handles the logic to clear the shopping cart of a specific user.
 * This servlet supports both GET and POST requests by forwarding GET to POST.
 * 
 * Request parameters expected:
 * - userid: the ID of the user whose cart is to be cleared.
 * 
 * On success or failure, redirects to cart.jsp with appropriate session messages.
 */
@WebServlet("/clearCart")
public class clearCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * Default constructor
     */
    public clearCartServlet() {
        super();
    }

    /**
     * Handles HTTP GET requests by forwarding them to doPost method
     * for consistent handling of the clear cart action.
     * 
     * @param req  HttpServletRequest object containing client request
     * @param res  HttpServletResponse object for the response
     * @throws ServletException in case of Servlet related issues
     * @throws IOException in case of I/O errors
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doPost(req, res);
    }

    /**
     * Handles HTTP POST requests to clear the shopping cart for a given user.
     * Validates the user ID parameter and attempts to clear the user's cart using DAO.
     * Sets appropriate session messages based on the outcome and redirects to cart.jsp.
     * 
     * @param req  HttpServletRequest object containing client request
     * @param res  HttpServletResponse object for the response
     * @throws ServletException in case of Servlet related issues
     * @throws IOException in case of I/O errors
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            // Retrieve user ID from request parameters
            String useridStr = req.getParameter("userid");

            // Validate user ID presence
            if (useridStr == null || useridStr.trim().isEmpty()) {
                HttpSession session = req.getSession();
                session.setAttribute("failedMsg", "Invalid user session!");
                res.sendRedirect("cart.jsp");
                return;
            }

            // Parse user ID to integer
            int userid = Integer.parseInt(useridStr);

            // Initialize DAO with database connection
            cartDaoImpl cdi = new cartDaoImpl(dbconnect.getConn());
            HttpSession session = req.getSession();

            // Attempt to clear the cart for the user
            boolean isCleared = cdi.clearCart(userid);

            // Set success or failure message and redirect accordingly
            if (isCleared) {
                session.setAttribute("successMsg", "Cart cleared successfully!");
            } else {
                session.setAttribute("failedMsg", "Failed to clear cart!");
            }
            res.sendRedirect("cart.jsp");

        } catch (NumberFormatException e) {
            // Handles invalid user ID format
            HttpSession session = req.getSession();
            session.setAttribute("failedMsg", "Invalid user ID!");
            res.sendRedirect("cart.jsp");
        } catch (Exception e) {
            // Handles any other errors during the clearing process
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("failedMsg", "An error occurred while clearing cart!");
            res.sendRedirect("cart.jsp");
        }
    }
}
