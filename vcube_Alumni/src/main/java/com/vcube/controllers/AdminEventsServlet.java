package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import com.vcube.dao.EventDAO;
import com.vcube.model.Alumni;
import com.vcube.model.Event;

@WebServlet("/admin-events")
public class AdminEventsServlet extends HttpServlet {
    
    // GET: Show the list of events
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }
        
        // Handle Delete Request
        String deleteId = req.getParameter("delete");
        if(deleteId != null) {
            EventDAO.deleteEvent(Integer.parseInt(deleteId));
        }

        List<Event> list = EventDAO.getAllEvents();
        req.setAttribute("events", list);
        req.getRequestDispatcher("admin/manage-events.jsp").forward(req, resp);
    }

    // POST: Add a new event
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = req.getParameter("title");
        String desc = req.getParameter("description");
        String dateStr = req.getParameter("date");
        String type = req.getParameter("type");
        String loc = req.getParameter("location");
        String link = req.getParameter("link"); 

        Event e = new Event();
        // New Input

  
        e.setTitle(title);
        e.setDescription(desc);
        e.setEventDate(Date.valueOf(dateStr));
        e.setType(type);
        e.setLocation(loc);
        e.setExternalLink(link);

        EventDAO.addEvent(e);
        resp.sendRedirect("admin-events"); // Refresh page
    }
   
}