package com.vcube.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.vcube.dao.ContactDAO;
import com.vcube.model.Alumni;
import com.vcube.model.ContactMessage;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    // GET: Admin views list OR User views page
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Alumni user = (session != null) ? (Alumni) session.getAttribute("user") : null;

        // If Admin, show the Manage Messages page
        if (user != null && "ADMIN".equals(user.getRole())) {
            
            // Handle Delete
            String deleteId = req.getParameter("delete");
            if (deleteId != null) {
                ContactDAO.deleteMessage(Integer.parseInt(deleteId));
            }
            
            req.setAttribute("messages", ContactDAO.getAllMessages());
            req.getRequestDispatcher("admin/manage-contacts.jsp").forward(req, resp);
        } else {
            // If Student or Public, show the Contact Form
            req.getRequestDispatcher("contact.jsp").forward(req, resp);
        }
    }

    // POST: User submits a message
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String subject = req.getParameter("subject");
        String message = req.getParameter("message");

        ContactMessage msg = new ContactMessage();
        msg.setName(name);
        msg.setEmail(email);
        msg.setSubject(subject);
        msg.setMessage(message);

        if (ContactDAO.saveMessage(msg)) {
            resp.sendRedirect("contact.jsp?success=1");
        } else {
            resp.sendRedirect("contact.jsp?error=1");
        }
    }
}