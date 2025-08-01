package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.yash.HomeVibes.daoImpl.productDaoImpl;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class deleteProductServlet
 * Handles the deletion of a product based on the product ID passed as a request parameter.
 * The servlet processes HTTP GET requests to delete the specified product from the database.
 * 
 * Request parameters expected:
 * - pid: the ID of the product to be deleted.
 * 
 * On success or failure, redirects to adminProductView.jsp with appropriate session messages.
 */
@WebServlet("/deleteProduct")
public class deleteProductServlet extends HttpServlet {

    /**
     * Handles HTTP GET requests to delete a product.
     * 
     * @param req  HttpServletRequest containing the product ID parameter "pid"
     * @param resp HttpServletResponse used to redirect after the operation
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an input or output error is detected
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Parse product ID parameter from request
        int pid = Integer.parseInt(req.getParameter("pid"));

        // Initialize DAO with database connection
        productDaoImpl pdi = new productDaoImpl(dbconnect.getConn());

        // Attempt to delete the product by ID
        boolean isDeleted = pdi.deleteProduct(pid);

        // Get current session to set messages for user feedback
        HttpSession session = req.getSession();

        if (isDeleted) {
            // Product deleted successfully
            session.setAttribute("succMsg", "Product deleted successfully.");
        } else {
            // Deletion failed
            session.setAttribute("failedMsg", "Something went wrong on server.");
        }

        // Redirect to admin product view page
        resp.sendRedirect("adminProductView.jsp");
    }
}
