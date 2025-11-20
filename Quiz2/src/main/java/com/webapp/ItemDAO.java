package com.webapp;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ItemDAO {
    public List<String[]> getItems(int userId) {
        List<String[]> items = new ArrayList<>();
        String sql = "SELECT item_id, name, description FROM items WHERE user_id=?";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String[] row = new String[3];
                row[0] = String.valueOf(rs.getInt("item_id"));
                row[1] = rs.getString("name");
                row[2] = rs.getString("description");
                items.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    public List<String[]> searchItems(int userId, String keyword) {
        List<String[]> items = new ArrayList<>();
        String sql = "SELECT item_id, name, description FROM items WHERE user_id=? AND (name LIKE ? OR description LIKE ?)";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, "%" + keyword + "%");
            ps.setString(3, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String[] row = new String[3];
                row[0] = String.valueOf(rs.getInt("item_id"));
                row[1] = rs.getString("name");
                row[2] = rs.getString("description");
                items.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }
    public boolean addItem(int userId, String name, String desc) {
        String sql = "INSERT INTO items (user_id, name, description) VALUES (?, ?, ?)";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, desc);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean deleteItem(int itemId) {
        String sql = "DELETE FROM items WHERE item_id=?";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, itemId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateItem(int itemId, String name, String desc) {
        String sql = "UPDATE items SET name=?, description=? WHERE item_id=?";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, desc);
            ps.setInt(3, itemId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public String[] getItem(int itemId) {
        String sql = "SELECT item_id, name, description FROM items WHERE item_id=?";
        try (Connection conn = DB.connect();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, itemId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String[] item = new String[3];
                item[0] = String.valueOf(rs.getInt("item_id"));
                item[1] = rs.getString("name");
                item[2] = rs.getString("description");
                return item;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
