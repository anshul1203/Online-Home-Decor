package com.yash.HomeVibes.controller;

import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.yash.HomeVibes.entity.user;
import com.yash.HomeVibes.daoImpl.userDaoImpl;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class registerServlet
 * Handles registration of new users with the role "user".
 * Processes POST requests containing user details, checks for existing account,
 * and attempts user registration.
 * 
 * Request Parameters:
 * - firstName: User's first name (String)
 * - lastName: User's last name (String)
 * - email: User's email address (String)
 * - password: User's password (String)
 * 
 * Behavior:
 * - Validates if a user with the given email already exists.
 * - If user exists, sets an error message in session and redirects to "register.jsp".
 * - If new user, attempts to register and sets success or error messages accordingly.
 * - Redirects back to "register.jsp" in all cases.
 */
@WebServlet("/register")
public class registerServlet extends HttpServlet {

    /**
     * Handles HTTP POST requests to register a new user.
     * Extracts user details from the request, checks if the email is already registered,
     * and then registers the user if not already existing.
     * Sets appropriate session messages and redirects to the registration page.
     * 
     * @param request  HttpServletRequest containing user registration data
     * @param response HttpServletResponse used to redirect the client
     * @throws IOException if an input or output error is detected during redirection
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Retrieve parameters from the request
        String fname = request.getParameter("firstName");
        String lname = request.getParameter("lastName");    
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = "user";  // Role is fixed as "user"

        // Create a new user entity with the provided details
        user u = new user(fname, lname, email, password, role);

        // Initialize user DAO with a database connection
        userDaoImpl dao = new userDaoImpl(dbconnect.getConn());

        // Get current HTTP session to store messages
        HttpSession session = request.getSession();

        // Check if the user email already exists
        if (dao.isUserExist(email)) {
            // Email already registered, set error message and redirect
            session.setAttribute("errorMsg", "Account already exists");
            response.sendRedirect("register.jsp");
            return;
        }

        // Attempt to register the new user
        boolean isRegistered = dao.userRegister(u);

        if (isRegistered) {
            // Registration successful, set success message
            session.setAttribute("successMsg", "User registered successfully.");
        } else {
            // Registration failed, set error message
            session.setAttribute("errorMsg", "Something went wrong on the server.");
        }

        // Redirect back to the registration page in all cases
        response.sendRedirect("register.jsp");
    }
}
