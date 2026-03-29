package com.medbook.servlet;

import com.medbook.util.DBConnection;
import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * Simple Doctors Servlet
 * Displays list of available doctors
 */
public class DoctorsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = request.getSession();
        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        // Get doctors from database
        List<Map<String, String>> doctors = new ArrayList<>();
        Connection conn = DBConnection.getConnection();
        
        if (conn != null) {
            try {
                String sql = "SELECT id, first_name, last_name, specialization FROM doctors";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql);

                while (rs.next()) {
                    Map<String, String> doctor = new HashMap<>();
                    doctor.put("id", rs.getString("id"));
                    doctor.put("firstName", rs.getString("first_name"));
                    doctor.put("lastName", rs.getString("last_name"));
                    doctor.put("specialization", rs.getString("specialization"));
                    doctors.add(doctor);
                }

                rs.close();
                stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            } finally {
                DBConnection.closeConnection(conn);
            }
        }

        request.setAttribute("doctors", doctors);
        request.getRequestDispatcher("doctors.jsp").forward(request, response);
    }
}
