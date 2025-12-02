
package com.vcube.dao;
import com.vcube.model.User;
import com.vcube.util.DBConnection;
import java.sql.*;
public class UserDAO {
    public static int create(User u){
        try(Connection con = DBConnection.getConnection()){
            String sql = "INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1,u.getName()); ps.setString(2,u.getEmail());
            ps.setString(3,u.getPassword()); ps.setString(4, u.getRole()==null?"ALUMNI":u.getRole());
            int k = ps.executeUpdate();
            if(k>0){
                ResultSet rs = ps.getGeneratedKeys();
                if(rs.next()) return rs.getInt(1);
            }
        }catch(Exception e){ e.printStackTrace(); }
        return -1;
    }
    public static User findByEmail(String email){
        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?");
            ps.setString(1,email);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                User u = new User();
                u.setId(rs.getInt("id")); u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email")); u.setPassword(rs.getString("password"));
                u.setRole(rs.getString("role"));
                return u;
            }
        }catch(Exception e){ e.printStackTrace(); }
        return null;
    }
}
