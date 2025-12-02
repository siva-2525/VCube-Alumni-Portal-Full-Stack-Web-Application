package com.vcube.dao;

import com.vcube.model.Event;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {

    // 1. List All Events
    public static List<Event> getAllEvents() {
        List<Event> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM events ORDER BY event_date DESC");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Event e = new Event();
                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setExternalLink(rs.getString("external_link"));
                e.setDescription(rs.getString("description"));
                e.setEventDate(rs.getDate("event_date"));
                e.setType(rs.getString("type"));
                e.setLocation(rs.getString("location"));
                list.add(e);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 2. Add New Event
 // Update INSERT Query
    public static boolean addEvent(Event e) {
        try (Connection conn = DBConnection.getConnection()) {
            // Added external_link column
            String sql = "INSERT INTO events (title, description, event_date, type, location, external_link) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, e.getTitle());
            ps.setString(2, e.getDescription());
            ps.setDate(3, e.getEventDate());
            ps.setString(4, e.getType());
            ps.setString(5, e.getLocation());
            ps.setString(6, e.getExternalLink()); // Set the link
            return ps.executeUpdate() > 0;
        } catch (Exception ex) { ex.printStackTrace(); return false; }
    }

    // 3. Delete Event
    public static boolean deleteEvent(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            return conn.createStatement().executeUpdate("DELETE FROM events WHERE id=" + id) > 0;
        } catch (Exception e) { return false; }
    }

    // 4. Get Recent Events (For Homepage)
    public static List<Event> getRecentEventsByType(String type, int limit) {
        List<Event> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM events WHERE type = ? ORDER BY event_date DESC LIMIT ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, type);
            ps.setInt(2, limit);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Event e = new Event();
                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setExternalLink(rs.getString("external_link"));
                e.setDescription(rs.getString("description"));
                e.setEventDate(rs.getDate("event_date"));
                e.setType(rs.getString("type"));
                e.setLocation(rs.getString("location"));
                list.add(e);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 5. Apply for Event (Student)
    public static boolean applyForEvent(int studentId, int eventId) {
        // First check if they already applied to avoid duplicates
        if(hasApplied(studentId, eventId)) {
            return false; 
        }
        
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO applications (student_id, event_id) VALUES (?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, studentId);
            ps.setInt(2, eventId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false; 
        }
    }

    // 6. Check if Already Applied (Helper)
    public static boolean hasApplied(int studentId, int eventId) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT id FROM applications WHERE student_id=? AND event_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, studentId);
            ps.setInt(2, eventId);
            
            // If next() is true, it means a row exists (Already Applied)
            return ps.executeQuery().next(); 
            
        } catch (Exception e) { 
            e.printStackTrace();
            return false; 
        }
        // Error was here: Removed the unreachable 'return false' that was previously here.
    }
}