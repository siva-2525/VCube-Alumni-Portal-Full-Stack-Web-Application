package com.vcube.dao;

import com.vcube.model.ContactMessage;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO {

    // 1. Save New Message (Public User)
    public static boolean saveMessage(ContactMessage msg) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO contact_messages (name, email, subject, message) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, msg.getName());
            ps.setString(2, msg.getEmail());
            ps.setString(3, msg.getSubject());
            ps.setString(4, msg.getMessage());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // 2. Get All Messages (Admin View)
    public static List<ContactMessage> getAllMessages() {
        List<ContactMessage> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM contact_messages ORDER BY created_at DESC");
            while (rs.next()) {
                ContactMessage m = new ContactMessage();
                m.setId(rs.getInt("id"));
                m.setName(rs.getString("name"));
                m.setEmail(rs.getString("email"));
                m.setSubject(rs.getString("subject"));
                m.setMessage(rs.getString("message"));
                m.setStatus(rs.getString("status"));
                m.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(m);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    // 3. Delete Message
    public static void deleteMessage(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.createStatement().executeUpdate("DELETE FROM contact_messages WHERE id=" + id);
        } catch (Exception e) { e.printStackTrace(); }
    }
}