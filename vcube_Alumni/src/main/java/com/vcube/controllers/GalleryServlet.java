package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import com.vcube.dao.GalleryDAO;
import com.vcube.model.GalleryImage;

@WebServlet("/gallery")
@MultipartConfig(fileSizeThreshold=1024*1024*2, maxFileSize=1024*1024*10, maxRequestSize=1024*1024*50)
public class GalleryServlet extends HttpServlet {

    // GET: Show Gallery (Both Admin & Student see this)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        
        // Admin Deletion Logic
        if ("delete".equals(action)) {
            if (req.getSession().getAttribute("user") != null) {
                int id = Integer.parseInt(req.getParameter("id"));
                GalleryDAO.deleteImage(id);
            }
            resp.sendRedirect("gallery");
            return;
        }

        // Fetch Data & Show Page
        req.setAttribute("images", GalleryDAO.getAllImages());
        req.getRequestDispatcher("gallery.jsp").forward(req, resp);
    }

    // POST: Upload Image (Admin Only)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Part part = req.getPart("photo");
            String caption = req.getParameter("caption");
            String category = req.getParameter("category");

            String fileName = "gallery_" + System.currentTimeMillis() + "_" + part.getSubmittedFileName();
            String uploadPath = req.getServletContext().getRealPath("") + File.separator + "uploads";
            
            // Create folder if missing
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            
            part.write(uploadPath + File.separator + fileName);

            GalleryImage g = new GalleryImage();
            g.setImagePath("uploads/" + fileName); // Save relative path
            g.setCaption(caption);
            g.setCategory(category);

            GalleryDAO.addImage(g);
            resp.sendRedirect("gallery?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("gallery?error=1");
        }
    }
}