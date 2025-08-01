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
 * Servlet implementation class editProductServlet
 * Handles updating an existing product's details, including optional image upload.
 * Accepts multipart/form-data POST requests to update product data in the database.
 * 
 * Request Parameters:
 * - pid: product ID (required)
 * - productName: name of the product (required)
 * - price: price of the product (required)
 * - quantity: quantity available (required)
 * - description: description of the product (optional)
 * - category: product category (optional)
 * - productImage: an image file to update the product image (optional)
 * 
 * Behavior:
 * - Validates input parameters and file uploads.
 * - Limits image file size to 64KB and restricts to image content type.
 * - Calls DAO to update the product.
 * - Sets appropriate session messages on success or failure.
 * - Redirects to either editProduct.jsp (with pid) on failure or adminProductView.jsp on success.
 */
@WebServlet("/UpdateProductServlet")
@MultipartConfig(maxFileSize = 1024 * 1024 * 2) // Maximum file upload size 2MB (but image limited to 64KB in logic)
public class editProductServlet extends HttpServlet {

    /**
     * Handles HTTP POST requests to update an existing product.
     * Validates request parameters and optional image upload, then updates
     * the product record using productDaoImpl.
     * 
     * @param req HttpServletRequest containing form data and multipart file parts
     * @param res HttpServletResponse used for redirecting after processing
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs during request processing
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();

        try {
            // Retrieve and validate product ID parameter
            String pidParam = req.getParameter("pid");
            if (pidParam == null || pidParam.trim().isEmpty()) {
                session.setAttribute("updateError", "Invalid item ID");
                res.sendRedirect("adminProductView.jsp");
                return;
            }

            int pid = Integer.parseInt(pidParam);

            // Retrieve product details from the request
            String product_name = req.getParameter("productName");
            String price = req.getParameter("price");
            String quantity = req.getParameter("quantity");
            String description = req.getParameter("description");
            String category = req.getParameter("category");

            // Validate required fields productName, price, and quantity
            if (product_name == null || product_name.trim().isEmpty() ||
                price == null || price.trim().isEmpty() ||
                quantity == null || quantity.trim().isEmpty()) {
                session.setAttribute("updateError", "Please fill all required fields");
                res.sendRedirect("editProduct.jsp?pid=" + pid);
                return;
            }

            // Create product entity and set updated details
            Product i = new Product();
            i.setIdproducts(pid);
            i.setProduct_name(product_name.trim());
            i.setPrice(price.trim());
            i.setQuantity(quantity.trim());
            i.setDescription(description != null ? description.trim() : "");
            i.setCategory(category);

            // Handle optional product image file upload
            Part itemimg = req.getPart("productImage");
            if (itemimg != null && itemimg.getSize() > 0) {
                // Enforce 64KB image file size limit
                if (itemimg.getSize() > 64 * 1024) {
                    session.setAttribute("updateError", "Image file size should not exceed 64KB");
                    res.sendRedirect("editProduct.jsp?pid=" + pid);
                    return;
                }

                // Validate the MIME type to ensure it is an image
                String contentType = itemimg.getContentType();
                if (contentType == null || !contentType.startsWith("image/")) {
                    session.setAttribute("updateError", "Please select a valid image file");
                    res.sendRedirect("editProduct.jsp?pid=" + pid);
                    return;
                }

                // Set the uploaded image part in the product entity for DAO to handle
                i.setImage(itemimg);
            } else {
                // If no new image uploaded, keep existing image (by passing null)
                i.setImage(null);
            }

            // Update product in database using DAO
            productDaoImpl idi = new productDaoImpl(dbconnect.getConn());
            boolean updateSuccess = idi.updateProduct(i);

            if (updateSuccess) {
                // Update succeeded
                session.setAttribute("ItemAddMesg", "Item updated successfully.");
                res.sendRedirect("adminProductView.jsp");
            } else {
                // Update failed, redirect back to edit form with error
                session.setAttribute("updateError", "Failed to update item. Please try again.");
                res.sendRedirect("editProduct.jsp?pid=" + pid);
            }

        } catch (NumberFormatException e) {
            // Handle invalid product ID format
            session.setAttribute("updateError", "Invalid item ID format");
            res.sendRedirect("adminProductView.jsp");
        } catch (Exception e) {
            // Handle other exceptions, log for debugging
            e.printStackTrace();
            session.setAttribute("updateError", "An error occurred while updating the item");
            res.sendRedirect("adminProductView.jsp");
        }
    }
}
