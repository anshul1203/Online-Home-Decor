package com.yash.HomeVibes.controller;

import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.yash.HomeVibes.entity.user;
import com.yash.HomeVibes.daoImpl.userDaoImpl;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class registerAdminServlet
 * Handles the registration process for new admin users.
 * Accepts POST requests with admin user details, validates against existing users,
 * and registers the new admin if not already present.
 * 
 * Request Parameters:
 * - firstName: Admin user's first name (String)
 * - lastName: Admin user's last name (String)
 * - email: Admin user's email address (String)
 * - password: Admin user's password (String)
 * 
 * Behavior:
 * - Checks if a user with the given email already exists.
 * - If user exists, sets an error message in session and redirects to 'register.jsp'.
 * - If user does not exist, attempts to register a new admin user.
 * - On successful registration, sets a success message and redirects to 'addAdmin.jsp'.
 * - On failure, sets an error message and redirects to 'addAdmin.jsp'.
 */
@WebServlet("/registerAdmin")
public class registerAdminServlet extends HttpServlet {

    /**
     * Handles HTTP POST requests to register a new admin user.
     * Retrieves user details from the request, checks for existing account,
     * and registers the user if not already present.
     * Sets session messages and redirects accordingly based on the registration outcome.
     * 
     * @param request  HttpServletRequest containing the admin registration parameters
     * @param response HttpServletResponse used to send redirects
     * @throws IOException if an input or output error is detected
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Retrieve admin user details from request parameters
        String fname = request.getParameter("firstName");
        String lname = request.getParameter("lastName");    
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = "admin"; // Role fixed as "admin"

        // Create a user entity with the provided details
        user u = new user(fname, lname, email, password, role);

        // Initialize DAO with a database connection
        userDaoImpl dao = new userDaoImpl(dbconnect.getConn());

        // Get current HTTP session for setting feedback messages
        HttpSession session = request.getSession();

        // Check if a user with the given email already exists
        if (dao.isUserExist(email)) {
            // User exists, set error message and redirect back to registration page
            session.setAttribute("errorMsg", "Account already exists");
            response.sendRedirect("register.jsp");
            return;
        }

        // Attempt to register the new admin user
        boolean isRegistered = dao.userRegister(u);

        if (isRegistered) {
            // Registration successful, set success message and redirect
            session.setAttribute("successMsg", "Admin registered successfully.");
            response.sendRedirect("addAdmin.jsp");
        } else {
            // Registration failed, set error message and redirect
            session.setAttribute("errorMsg", "Something went wrong on the server.");
            response.sendRedirect("addAdmin.jsp");
        }
    }
}
