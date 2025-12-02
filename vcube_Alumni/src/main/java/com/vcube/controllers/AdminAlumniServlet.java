package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/admin-alumni")
public class AdminAlumniServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        // 1. Security Check
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // 2. Handle Delete Action
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            String idStr = req.getParameter("id");
            if (idStr != null) {
                int id = Integer.parseInt(idStr);
                // Prevent Admin from deleting themselves!
                if (id != user.getId()) {
                    AlumniDAO.deleteAlumni(id);
                }
            }
            // Redirect to refresh the list cleanly
            resp.sendRedirect("admin-alumni");
            return;
        }

        // 3. Fetch Data & Show List
        List<Alumni> list = AlumniDAO.getAlumniByFilters(null, null, null);
        req.setAttribute("data", list);
        req.getRequestDispatcher("admin/manage-alumni.jsp").forward(req, resp);
    }
}