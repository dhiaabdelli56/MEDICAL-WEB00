package com.medbook.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * Simple Logout Servlet
 * Handles user logout
 */
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Invalidate session
        HttpSession session = request.getSession();
        session.invalidate();

        // Redirect to login
        response.sendRedirect("login");
    }
}
