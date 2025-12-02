package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import com.vcube.dao.EventDAO;
import com.vcube.model.Event;

@WebServlet("/student-events")
public class StudentEventsServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Fetch all events
        List<Event> allEvents = EventDAO.getAllEvents();

        // Optional: Simple filter if user clicked "Jobs" vs "Events"
        String filterType = req.getParameter("type"); // e.g., "PLACEMENT" or "WORKSHOP"
        
        if (filterType != null && !filterType.isEmpty()) {
            allEvents = allEvents.stream()
                .filter(e -> e.getType().equalsIgnoreCase(filterType))
                .collect(Collectors.toList());
        }

        req.setAttribute("events", allEvents);
        req.getRequestDispatcher("events.jsp").forward(req, resp);
    }
}