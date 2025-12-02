package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import org.mindrot.jbcrypt.BCrypt;
import com.vcube.dao.AlumniDAO;
import com.vcube.model.Alumni;

@WebServlet("/register")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class RegisterServlet extends HttpServlet {
    
    // Helper to extract file extension
    private String getFileExtension(String fileName) {
        if (fileName == null || fileName.lastIndexOf('.') == -1) return "";
        return fileName.substring(fileName.lastIndexOf('.'));
    }

    // Helper to save file
    private String saveFile(Part part, HttpServletRequest req, String prefix) throws IOException {
        if (part != null && part.getSize() > 0) {
            String submitted = part.getSubmittedFileName();
            String ext = getFileExtension(submitted);
            String fileName = prefix + "_" + System.currentTimeMillis() + ext;
            
            String uploadPath = req.getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            
            part.write(uploadPath + File.separator + fileName);
            return "uploads/" + fileName; // Return DB path
        }
        return null;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // 1. Capture Data
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String pass = req.getParameter("password");
            String branch = req.getParameter("branch");
            String passout = req.getParameter("passout_year");
            String company = req.getParameter("company");
            String designation = req.getParameter("designation");
            String location = req.getParameter("location");

            // 2. Check Exists
            if (AlumniDAO.findByEmail(email) != null) {
                resp.sendRedirect("register.jsp?error=exists");
                return;
            }

            // 3. Hash Password
            String hashed = BCrypt.hashpw(pass, BCrypt.gensalt());

            // 4. Handle Uploads (Profile & Resume)
            String profilePath = saveFile(req.getPart("profile"), req, "profile");
            String resumePath = saveFile(req.getPart("resume"), req, "resume");

            // 5. Create Object
            Alumni a = new Alumni();
            a.setName(name); a.setEmail(email); a.setPassword(hashed);
            a.setBranch(branch); a.setPassoutYear(passout);
            a.setCompany(company); a.setDesignation(designation);
            a.setLocation(location);
            a.setProfilePic(profilePath);
            a.setResume(resumePath); // Need to add setResume to Alumni.java model!
            a.setRole("ALUMNI");

            // 6. Save
            if (AlumniDAO.register(a)) {
                resp.sendRedirect("login.jsp?registered=true");
            } else {
                resp.sendRedirect("register.jsp?error=db");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("register.jsp?error=exception");
        }
    }
}