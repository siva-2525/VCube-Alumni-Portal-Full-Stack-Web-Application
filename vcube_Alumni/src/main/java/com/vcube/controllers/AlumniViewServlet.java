package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/alumni-view")
public class AlumniViewServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Alumni a = AlumniDAO.findById(id);
            if (a != null) {
                req.setAttribute("alumni", a);
                req.getRequestDispatcher("alumni-view.jsp").forward(req, resp);
                return;
            }
        } catch (Exception e) {}
        resp.sendRedirect("alumni");
    }
}