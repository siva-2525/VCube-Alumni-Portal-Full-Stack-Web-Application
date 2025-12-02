package com.vcube.dao;

import com.vcube.model.SuccessStory;
import com.vcube.model.Mentor;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContentDAO {

    // --- SUCCESS STORIES ---
	public static List<SuccessStory> getAllStories() {
	    List<SuccessStory> list = new ArrayList<>();
	    try (Connection conn = DBConnection.getConnection()) {
	        ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM success_stories ORDER BY id DESC");
	        while (rs.next()) {
	            SuccessStory s = new SuccessStory();
	            s.setId(rs.getInt("id"));
	            s.setStudentName(rs.getString("student_name"));
	            
	            // FIX: Match DB column names
	            s.setCompany(rs.getString("company_name")); 
	            s.setSalaryPackage(rs.getString("package"));
	            
	            s.setDesignation(rs.getString("designation"));
	            s.setPhotoPath(rs.getString("photo_path"));
	            list.add(s);
	        }
	    } catch (Exception e) { e.printStackTrace(); }
	    return list;
	}
    public static boolean addStory(SuccessStory s) {
        try (Connection conn = DBConnection.getConnection()) {
            // FIX: Changed 'company' to 'company_name' and 'salary_package' to 'package' 
            // to match your specific database table definition.
            String sql = "INSERT INTO success_stories (student_name, company_name, package, designation, photo_path) VALUES (?,?,?,?,?)";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, s.getStudentName());
            ps.setString(2, s.getCompany());
            ps.setString(3, s.getSalaryPackage());
            ps.setString(4, s.getDesignation());
            ps.setString(5, s.getPhotoPath());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) { 
            e.printStackTrace(); 
            return false; 
        }
    }

    public static void deleteStory(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.createStatement().executeUpdate("DELETE FROM success_stories WHERE id=" + id);
        } catch (Exception e) { e.printStackTrace(); }
    }

    // --- MENTORS ---
    public static List<Mentor> getAllMentors() {
        List<Mentor> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM mentors");
            while (rs.next()) {
                Mentor m = new Mentor();
                m.setId(rs.getInt("id"));
                m.setName(rs.getString("name"));
                m.setExpertise(rs.getString("expertise"));
                m.setExperience(rs.getString("experience"));
                m.setPhotoPath(rs.getString("photo_path"));
                list.add(m);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public static boolean addMentor(Mentor m) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO mentors (name, expertise, experience, photo_path) VALUES (?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, m.getName());
            ps.setString(2, m.getExpertise());
            ps.setString(3, m.getExperience());
            ps.setString(4, m.getPhotoPath());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
    
    public static void deleteMentor(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.createStatement().executeUpdate("DELETE FROM mentors WHERE id=" + id);
        } catch (Exception e) { e.printStackTrace(); }
    }
}