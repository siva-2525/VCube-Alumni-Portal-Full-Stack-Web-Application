package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/update-profile")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class UpdateProfileServlet extends HttpServlet {

    private String saveFile(Part part, HttpServletRequest req, String prefix) throws IOException {
        if (part != null && part.getSize() > 0) {
            String submitted = part.getSubmittedFileName();
            String ext = submitted.substring(submitted.lastIndexOf('.'));
            String fileName = prefix + "_" + System.currentTimeMillis() + ext;
            String uploadPath = req.getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            part.write(uploadPath + File.separator + fileName);
            return "uploads/" + fileName; 
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("update-profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Alumni currentUser = (Alumni) session.getAttribute("user");

        if (currentUser == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            // 1. Capture Form Data
            currentUser.setCompany(req.getParameter("company"));
            currentUser.setDesignation(req.getParameter("designation"));
            currentUser.setLocation(req.getParameter("location"));
            currentUser.setBio(req.getParameter("bio"));

            // 2. Handle Profile Picture
            String newPic = saveFile(req.getPart("profile"), req, "profile");
            if (newPic != null) currentUser.setProfilePic(newPic);

            // 3. Handle Resume PDF
            String newResume = saveFile(req.getPart("resume"), req, "resume");
            if (newResume != null) currentUser.setResume(newResume);

            // 4. Update Database
            if (AlumniDAO.updateAlumni(currentUser)) {
                session.setAttribute("user", currentUser); // Refresh session data
                resp.sendRedirect("main-menu.jsp?updated=true");
            } else {
                resp.sendRedirect("update-profile.jsp?error=db");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("update-profile.jsp?error=exception");
        }
    }
}