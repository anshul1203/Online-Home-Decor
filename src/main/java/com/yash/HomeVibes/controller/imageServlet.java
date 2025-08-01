package com.yash.HomeVibes.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class imageServlet
 * This servlet retrieves an image from the database (stored as a byte array)
 * for a specific product identified by the 'id' request parameter and streams it
 * back in the HTTP response as an image/jpeg content type.
 * 
 * Request parameters expected:
 * - id: the ID of the product whose image is requested.
 * 
 * The image is fetched from the "products" table column "image" using the product ID.
 * If no image is found, the servlet returns no image content.
 * 
 * The servlet responds only to HTTP GET requests.
 */
@WebServlet("/image")

/**
 * Handles the HTTP GET request to retrieve a product image from the database.
 * Reads the 'id' request parameter, queries the database for the image,
 * and writes the image bytes to the response output stream with content-type "image/jpeg".
 *
 * @param req  HttpServletRequest containing the "id" parameter for the product
 * @param resp HttpServletResponse used to write the image bytes as the response
 * @throws ServletException if a servlet-specific error occurs
 * @throws IOException      if an I/O error occurs while writing the image
 */
public class imageServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
        // Parse the product ID from the request parameter "id"
		int itemId = Integer.parseInt(req.getParameter("id"));
		
        // Establish database connection
		Connection conn = dbconnect.getConn();
		try {
			
            // Prepare SQL query to fetch image bytes from the products table
			String query = "SELECT image FROM products WHERE idproducts = ?";
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, itemId);
			
            // Execute query and get the result set
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				
                // Retrieve image bytes from the result set
				byte[] imgBytes = rs.getBytes("image");
				if (imgBytes != null) {
					
                    // Set content type to image/jpeg
					resp.setContentType("image/jpeg");
					
                    // Write image bytes to the response output stream
					resp.getOutputStream().write(imgBytes);
				}
			}
		} catch (Exception e) {
			
            // Log any exceptions during database access or stream writing
			e.printStackTrace();
		}
	}

}
