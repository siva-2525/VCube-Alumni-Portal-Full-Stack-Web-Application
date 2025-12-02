package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import com.vcube.dao.ContentDAO;
import com.vcube.model.Alumni;
import com.vcube.model.Mentor;
import com.vcube.model.SuccessStory;

@WebServlet("/admin-content")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class AdminContentServlet extends HttpServlet {

    // Helper to save file
    private String saveFile(Part part, HttpServletRequest req) throws IOException {
        if (part != null && part.getSize() > 0) {
            String fileName = "content_" + System.currentTimeMillis() + "_" + part.getSubmittedFileName();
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
        Alumni user = (Alumni) session.getAttribute("user");
        
        // Security Check
        if (user == null || !"ADMIN".equals(user.getRole())) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Handle Delete
        String action = req.getParameter("action");
        String idStr = req.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            if ("deleteStory".equals(action)) ContentDAO.deleteStory(id);
            if ("deleteMentor".equals(action)) ContentDAO.deleteMentor(id);
        }

        // Load Data
        req.setAttribute("stories", ContentDAO.getAllStories());
        req.setAttribute("mentors", ContentDAO.getAllMentors());
        req.getRequestDispatcher("admin/manage-content.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // DEBUG: Print to Console
            System.out.println("--- Admin Content Post Triggered ---");
            
            String type = req.getParameter("formType");
            System.out.println("Form Type: " + type);

            // Handle File Upload
            String photoPath = saveFile(req.getPart("photo"), req);
            System.out.println("Photo Saved At: " + photoPath);

            if ("story".equals(type)) {
                String sName = req.getParameter("studentName");
                String sComp = req.getParameter("company");
                String sPkg = req.getParameter("package");
                String sDesg = req.getParameter("designation");

                System.out.println("Saving Story: " + sName + " | " + sComp); // Debug Check

                SuccessStory s = new SuccessStory();
                s.setStudentName(sName);
                s.setCompany(sComp);
                s.setSalaryPackage(sPkg);
                s.setDesignation(sDesg);
                s.setPhotoPath(photoPath);
                
                boolean saved = ContentDAO.addStory(s);
                System.out.println("Saved to DB: " + saved);

            } else if ("mentor".equals(type)) {
                String mName = req.getParameter("name");
                String mExp = req.getParameter("expertise");
                String mYrs = req.getParameter("experience");

                System.out.println("Saving Mentor: " + mName); // Debug Check

                Mentor m = new Mentor();
                m.setName(mName);
                m.setExpertise(mExp);
                m.setExperience(mYrs);
                m.setPhotoPath(photoPath);
                
                ContentDAO.addMentor(m);
            }

        } catch (Exception e) {
            e.printStackTrace(); // This will print errors to your console
        }
        
        resp.sendRedirect("admin-content");
    }
}