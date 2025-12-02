package com.vcube.dao;

import com.vcube.model.JobReferral;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JobDAO {

    // 1. Alumni Posts a Job
    public static boolean postJob(JobReferral job) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO job_referrals (alumni_id, company_name, job_role, description, apply_link, status) VALUES (?, ?, ?, ?, ?, 'PENDING')";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, job.getAlumniId());
            ps.setString(2, job.getCompanyName());
            ps.setString(3, job.getJobRole());
            ps.setString(4, job.getDescription());
            ps.setString(5, job.getApplyLink());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // 2. Admin Views All Pending Jobs (With Alumni Info)
    public static List<JobReferral> getPendingJobs() {
        List<JobReferral> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            // JOIN query to get the name/email of the Alumni who posted it
            String sql = "SELECT j.*, a.name as alumni_name, a.email as alumni_email " +
                         "FROM job_referrals j " +
                         "JOIN alumni a ON j.alumni_id = a.id " +
                         "WHERE j.status = 'PENDING' ORDER BY j.created_at DESC";
            
            ResultSet rs = conn.createStatement().executeQuery(sql);
            while (rs.next()) {
                JobReferral j = new JobReferral();
                j.setId(rs.getInt("id"));
                j.setCompanyName(rs.getString("company_name"));
                j.setJobRole(rs.getString("job_role"));
                j.setDescription(rs.getString("description"));
                j.setApplyLink(rs.getString("apply_link"));
                j.setCreatedAt(rs.getTimestamp("created_at"));
                // Set Alumni Info
                j.setAlumniName(rs.getString("alumni_name"));
                j.setAlumniEmail(rs.getString("alumni_email"));
                list.add(j);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. Admin Approves Job (Moves it to main Events table or just marks Approved)
    // For simplicity, let's just mark it APPROVED and we can display Approved jobs on homepage
    public static boolean updateStatus(int id, String status) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("UPDATE job_referrals SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { return false; }
    }

    public static List<JobReferral> getJobsByAlumniId(int alumniId) {
        List<JobReferral> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM job_referrals WHERE alumni_id = ? ORDER BY created_at DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, alumniId);
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                JobReferral j = new JobReferral();
                j.setId(rs.getInt("id"));
                j.setCompanyName(rs.getString("company_name"));
                j.setJobRole(rs.getString("job_role"));
                j.setStatus(rs.getString("status")); // PENDING, APPROVED, REJECTED
                j.setCreatedAt(rs.getTimestamp("created_at"));
                // j.setAdminFeedback(rs.getString("admin_feedback")); // If you added the column
                list.add(j);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}