package com.yash.HomeVibes.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class logoutServlet
 * Handles user logout by removing the user object from the HTTP session
 * and redirecting to the login page with a logout success message.
 * 
 * This servlet responds to HTTP GET requests.
 */
@WebServlet("/logout")
public class logoutServlet extends HttpServlet {

    /**
     * Handles HTTP GET requests to log the user out.
     * Removes the 'user' attribute from the session,
     * sets a logout success message, and redirects to the login page.
     * 
     * @param req  HttpServletRequest object containing the client request
     * @param resp HttpServletResponse object for responding to the client
     * @throws ServletException if a servlet error occurs
     * @throws IOException      if an input/output error occurs
     */
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Get current session object
        HttpSession session = req.getSession();

        // Optionally retrieve user object (though not used here)
        session.getAttribute("user");

        // Remove user attribute from session to log out
        session.removeAttribute("user");

        // Set a logout success message in session
        session.setAttribute("logMsg", "Logout Successfully..");

        // Redirect to login page
        resp.sendRedirect("login.jsp");
    }

}
