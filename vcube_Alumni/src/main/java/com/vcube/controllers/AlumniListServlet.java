package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/alumni")
public class AlumniListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String year = req.getParameter("year");
        String branch = req.getParameter("branch");
        String search = req.getParameter("search");

        List<Alumni> list = AlumniDAO.getAlumniByFilters(year, branch, search);
        req.setAttribute("alumniList", list); // Matches JSP var
        req.getRequestDispatcher("alumni-list.jsp").forward(req, resp);
    }
}