package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.vcube.dao.JobDAO;
import com.vcube.model.Alumni;
import com.vcube.model.JobReferral;

@WebServlet("/jobs")
public class JobServlet extends HttpServlet {

    // POST: Alumni Submits a Job
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String company = req.getParameter("company");
        String role = req.getParameter("role");
        String desc = req.getParameter("description");
        String link = req.getParameter("link");

        JobReferral job = new JobReferral();
        job.setAlumniId(user.getId()); // Link to logged in user
        job.setCompanyName(company);
        job.setJobRole(role);
        job.setDescription(desc);
        job.setApplyLink(link);

        JobDAO.postJob(job);
        
        // Redirect with success message
        resp.sendRedirect("post-job.jsp?success=1");
    }

    // GET: Admin Views Pending Jobs or Approves/Rejects
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni user = (Alumni) session.getAttribute("user");

        // Security: Only Admin can see this list
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action != null) {
            int id = Integer.parseInt(req.getParameter("id"));
            if ("approve".equals(action)) JobDAO.updateStatus(id, "APPROVED");
            if ("reject".equals(action)) JobDAO.updateStatus(id, "REJECTED");
        }

        // Fetch Pending List
        req.setAttribute("pendingJobs", JobDAO.getPendingJobs());
        req.getRequestDispatcher("admin/manage-referrals.jsp").forward(req, resp);
    }
}