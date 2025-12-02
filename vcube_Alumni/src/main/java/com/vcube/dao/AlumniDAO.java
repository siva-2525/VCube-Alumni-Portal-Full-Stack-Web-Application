package com.vcube.dao;

import com.vcube.model.Alumni;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AlumniDAO {

    // 1. REGISTER (Now includes Resume)
    public static boolean register(Alumni user) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO alumni (name, email, password, branch, passout_year, company, designation, location, profile_pic, resume, role) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getBranch());
            ps.setString(5, user.getPassoutYear());
            ps.setString(6, user.getCompany());
            ps.setString(7, user.getDesignation());
            ps.setString(8, user.getLocation());
            ps.setString(9, user.getProfilePic());
            ps.setString(10, user.getResume()); // Added Resume
            ps.setString(11, "ALUMNI");

            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // 2. UPDATE PROFILE (Now includes Resume)
    public static boolean updateAlumni(Alumni user) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE alumni SET company=?, designation=?, location=?, bio=?, profile_pic=?, resume=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getCompany());
            ps.setString(2, user.getDesignation());
            ps.setString(3, user.getLocation());
            ps.setString(4, user.getBio());
            ps.setString(5, user.getProfilePic());
            ps.setString(6, user.getResume()); // Added Resume
            ps.setInt(7, user.getId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // 3. Find By Email
    public static Alumni findByEmail(String email) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM alumni WHERE email = ?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // 4. Find By ID
    public static Alumni findById(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM alumni WHERE id = ?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // 5. Filter List
    public static List<Alumni> getAlumniByFilters(String year, String branch, String search) {
        List<Alumni> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM alumni WHERE role = 'ALUMNI'");
        if (year != null && !year.isEmpty()) sql.append(" AND passout_year = ?");
        if (branch != null && !branch.isEmpty()) sql.append(" AND branch = ?");
        if (search != null && !search.trim().isEmpty()) sql.append(" AND name LIKE ?");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int idx = 1;
            if (year != null && !year.isEmpty()) ps.setString(idx++, year);
            if (branch != null && !branch.isEmpty()) ps.setString(idx++, branch);
            if (search != null && !search.trim().isEmpty()) ps.setString(idx++, "%" + search + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
   
    
 // --- 6. DELETE ALUMNI (Admin Only) ---
    public static boolean deleteAlumni(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            // Note: This will CASCADE delete their Job Referrals too because of FK setup
            String sql = "DELETE FROM alumni WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Helper: Map ResultSet to Object
    private static Alumni mapRow(ResultSet rs) throws SQLException {
        Alumni a = new Alumni();
        a.setId(rs.getInt("id"));
        a.setName(rs.getString("name"));
        a.setEmail(rs.getString("email"));
        a.setPassword(rs.getString("password"));
        a.setRole(rs.getString("role"));
        a.setBranch(rs.getString("branch"));
        a.setPassoutYear(rs.getString("passout_year"));
        a.setCompany(rs.getString("company"));
        a.setDesignation(rs.getString("designation"));
        a.setLocation(rs.getString("location"));
        a.setProfilePic(rs.getString("profile_pic"));
        a.setBio(rs.getString("bio"));
        a.setResume(rs.getString("resume")); // Added Resume Mapping
        return a;
    }
}