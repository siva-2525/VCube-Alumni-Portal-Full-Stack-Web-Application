package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.vcube.dao.JobDAO;
import com.vcube.model.Alumni;
import com.vcube.model.JobReferral;

@WebServlet("/alumni-dashboard")
public class AlumniDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Fetch "My Referrals" list
        List<JobReferral> myJobs = JobDAO.getJobsByAlumniId(user.getId());
        req.setAttribute("myReferrals", myJobs);

        // Forward to the JSP
        req.getRequestDispatcher("main-menu.jsp").forward(req, resp);
    }
}