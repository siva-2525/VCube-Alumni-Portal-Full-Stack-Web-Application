package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import org.mindrot.jbcrypt.BCrypt;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        try {
            // 1. Find User by Email
            Alumni user = AlumniDAO.findByEmail(email);

            // 2. Validate Password
            if (user != null && BCrypt.checkpw(pass, user.getPassword())) {
                
                // 3. Create Session & Save User
                HttpSession session = req.getSession();
                session.setAttribute("user", user);

                // 4. Redirect based on Role
                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    // Admin goes directly to the Admin Dashboard JSP
                    resp.sendRedirect("dashboard.jsp"); 
                } else {
                    // *** CRITICAL UPDATE ***
                    // Alumni go to the Servlet (alumni-dashboard), NOT the JSP directly.
                    // This Servlet fetches the "My Referrals" data before showing the page.
                    resp.sendRedirect("alumni-dashboard"); 
                }

            } else {
                // Login Failed
                resp.sendRedirect("login.jsp?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("login.jsp?error=error");
        }
    }
}