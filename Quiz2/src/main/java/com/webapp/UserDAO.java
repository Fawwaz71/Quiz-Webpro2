package com.webapp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    public Integer login(String username, String password) {
        String sql = "SELECT user_id FROM users WHERE username=? AND password=?";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("user_id");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean register(String username, String password) {
        String sqlCheck = "SELECT user_id FROM users WHERE username=?";
        String sqlInsert = "INSERT INTO users (username, password) VALUES (?, ?)";
        try (Connection conn = DB.connect()) {

            PreparedStatement psCheck = conn.prepareStatement(sqlCheck);
            psCheck.setString(1, username);
            ResultSet rs = psCheck.executeQuery();
            if(rs.next()){
                return false;
            }
            PreparedStatement psInsert = conn.prepareStatement(sqlInsert);
            psInsert.setString(1, username);
            psInsert.setString(2, password);
            return psInsert.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean changePassword(int userId, String oldPassword, String newPassword) {
        String sqlCheck = "SELECT password FROM users WHERE user_id=?";
        String sqlUpdate = "UPDATE users SET password=? WHERE user_id=?";
        try (Connection conn = DB.connect()) {

            PreparedStatement psCheck = conn.prepareStatement(sqlCheck);
            psCheck.setInt(1, userId);
            ResultSet rs = psCheck.executeQuery();
            if (rs.next() && rs.getString("password").equals(oldPassword)) {

                PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate);
                psUpdate.setString(1, newPassword);
                psUpdate.setInt(2, userId);
                return psUpdate.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
