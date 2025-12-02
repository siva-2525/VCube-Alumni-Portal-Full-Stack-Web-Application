package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.vcube.dao.ContentDAO;
import com.vcube.dao.EventDAO; // Import EventDAO

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        // 1. Fetch Success Stories & Mentors (Existing)
        req.setAttribute("stories", ContentDAO.getAllStories());
        req.setAttribute("mentors", ContentDAO.getAllMentors());
        
        // 2. NEW: Fetch Recent Jobs (For "Job Alerts" Sidebar)
        req.setAttribute("recentJobs", EventDAO.getRecentEventsByType("PLACEMENT", 5));
        
        // 3. NEW: Fetch Recent Workshops/Events (For "Institute Updates" Sidebar)
        // We can combine WORKSHOP and EVENT, or just pick WORKSHOP
        req.setAttribute("recentUpdates", EventDAO.getRecentEventsByType("WORKSHOP", 5));
        
        // 4. Forward to View
        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}