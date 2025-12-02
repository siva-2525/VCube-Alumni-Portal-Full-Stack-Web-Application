package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.vcube.dao.EventDAO;
import com.vcube.model.Alumni;

@WebServlet("/apply")
public class ApplicationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        // 1. Security Check
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // 2. Get Event ID
        String eventIdStr = req.getParameter("eid");
        
        if (eventIdStr != null) {
            int eventId = Integer.parseInt(eventIdStr);
            
            // 3. Save to DB
            boolean success = EventDAO.applyForEvent(user.getId(), eventId);
            
            if (success) {
                resp.sendRedirect("student-events?msg=applied");
            } else {
                resp.sendRedirect("student-events?msg=already");
            }
        } else {
            resp.sendRedirect("student-events");
        }
    }
}