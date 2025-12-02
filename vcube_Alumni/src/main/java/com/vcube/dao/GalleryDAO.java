package com.vcube.dao;

import com.vcube.model.GalleryImage;
import com.vcube.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GalleryDAO {

    public static List<GalleryImage> getAllImages() {
        List<GalleryImage> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM gallery ORDER BY id DESC");
            while (rs.next()) {
                GalleryImage g = new GalleryImage();
                g.setId(rs.getInt("id"));
                g.setImagePath(rs.getString("image_path"));
                g.setCaption(rs.getString("caption"));
                g.setCategory(rs.getString("category"));
                list.add(g);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public static boolean addImage(GalleryImage g) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO gallery (image_path, caption, category) VALUES (?, ?, ?)");
            ps.setString(1, g.getImagePath());
            ps.setString(2, g.getCaption());
            ps.setString(3, g.getCategory());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    public static void deleteImage(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.createStatement().executeUpdate("DELETE FROM gallery WHERE id=" + id);
        } catch (Exception e) { e.printStackTrace(); }
    }
}