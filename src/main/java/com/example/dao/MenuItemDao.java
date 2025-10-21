package com.example.dao;

import com.example.beans.MenuItem;
import com.example.utils.DBConnection;
import java.sql.*;
import java.util.*;

public class MenuItemDao {
    public static List<MenuItem> getAllMenuItems() {
        List<MenuItem> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM menu_items");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MenuItem item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("price"));
                list.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
