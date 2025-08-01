package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.yash.HomeVibes.daoImpl.productDaoImpl;
import com.yash.HomeVibes.entity.Product;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class productServlet
 * Handles adding a new product to the system.
 * Accepts multipart/form-data POST requests including product details and an optional product image.
 * 
 * Request Parameters:
 * - productName: Name of the product (String)
 * - price: Price of the product (String)
 * - quantity: Quantity available (String)
 * - description: Description of the product (String)
 * - productImage: Image file uploaded for the product (Part)
 * - category: Category of the product (String)
 * 
 * Behavior:
 * - Creates a Product entity from the request parameters.
 * - Uses productDaoImpl to add the product to the database.
 * - Sets success or error messages in the session accordingly.
 * - Redirects to adminProductView.jsp on success.
 * - No redirect or error handling on failure (can be improved).
 */
@WebServlet("/viewProduct")
@MultipartConfig(maxFileSize = 1024 * 64) // Maximum file size allowed for image upload: 64KB
public class productServlet extends HttpServlet {

    /**
     * Handles HTTP POST requests to add a new product.
     * Reads product details and image from request, creates a Product entity, and persists it using DAO.
     * Sets success or error session attributes and redirects appropriately.
     * 
     * @param req HttpServletRequest containing form data and file upload
     * @param res HttpServletResponse for sending redirects
     * @throws ServletException in case of servlet errors
     * @throws IOException if an I/O error occurs during processing
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // Retrieve product details from the request
        String product_name = req.getParameter("productName");
        String price = req.getParameter("price");
        String quantity = req.getParameter("quantity");
        String description = req.getParameter("description");
        Part image = req.getPart("productImage");
        String category = req.getParameter("category");

        // Create a new Product entity with the received data
        Product i = new Product(product_name, price, quantity, description, image, category);

        // Create DAO instance with DB connection to add product
        productDaoImpl idi = new productDaoImpl(dbconnect.getConn());

        // Obtain the current session to store messages
        HttpSession session = req.getSession();

        // Attempt to add the product to the database
        boolean v = idi.addProduct(i);

        if (v) {
            // On success, set success message and redirect to admin product view page
            session.setAttribute("ProductAddMesg", "Item Added Successfully...!");
            res.sendRedirect("adminProductView.jsp");
        } else {
            // On failure, set an error message in session
            session.setAttribute("ProductErrorMesg", "Something went wrong...!");
            // Note: You may want to add a redirect here to avoid hanging response
        }
    }
}
