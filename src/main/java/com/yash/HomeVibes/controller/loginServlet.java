package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.yash.HomeVibes.daoImpl.userDaoImpl;
import com.yash.HomeVibes.entity.user;
import com.yash.HomeVibes.util.dbconnect;

/**
 * Servlet implementation class loginServlet
 * Handles user login requests by validating user credentials.
 * Expects 'email' and 'password' parameters in the POST request.
 * 
 * On successful login:
 *   - Stores the user object in the session attribute 'user'.
 *   - Redirects admin users to 'adminHome.jsp'.
 *   - Redirects regular users to 'index.jsp'.
 * 
 * On login failure:
 *   - Sets an error message in session attribute 'InvalidMsg'.
 *   - Redirects back to 'login.jsp'.
 */
@WebServlet("/login")
public class loginServlet extends HttpServlet {

    /**
     * Handles HTTP POST requests for user login.
     * Retrieves email and password parameters, checks credentials via userDaoImpl,
     * and manages session and redirection based on authentication results.
     * 
     * @param req  HttpServletRequest containing login parameters
     * @param resp HttpServletResponse for sending redirects
     * @throws ServletException in case of servlet errors
     * @throws IOException      in case of I/O errors
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Retrieve email and password parameters from the request
        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        // Initialize DAO with database connection
        userDaoImpl dao = new userDaoImpl(dbconnect.getConn());

        // Attempt to authenticate the user using DAO
        user u = dao.loginUser(email, pass);

        // Get the current HTTP session
        HttpSession session = req.getSession();

        if (u != null) {
            // Valid user found - set user object in session
            session.setAttribute("user", u);

            // Redirect based on user role
            if ("admin".equalsIgnoreCase(u.getRole())) {
                resp.sendRedirect("adminHome.jsp");
            } else {
                resp.sendRedirect("index.jsp");
            }
        } else {
            // Invalid credentials - set error message and redirect to login page
            session.setAttribute("InvalidMsg", "Invalid Email & Password");
            resp.sendRedirect("login.jsp");
        }
    }
}
