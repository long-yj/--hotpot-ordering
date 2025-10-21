package com.example.dao;

import com.example.beans.Order;
import com.example.beans.MenuItem;
import com.example.utils.DBConnection;
import java.sql.*;
import java.util.*;

public class OrderDao {
    public static int saveOrder(Order order) {
        int status = 0;
        try {
            Connection conn = UserDao.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO orders(user_id, table_number, order_status, total_price) VALUES(?, ?, ?, ?)",
                Statement.RETURN_GENERATED_KEYS
            );
            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getTableNumber());
            ps.setString(3, order.getOrderStatus());
            ps.setDouble(4, order.getTotalPrice());
            status = ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                int orderId = rs.getInt(1);
                for (MenuItem item : order.getItems()) {
                    PreparedStatement psItem = conn.prepareStatement(
                        "INSERT INTO order_details(order_id, menu_item_id, quantity) VALUES(?, ?, ?)"
                    );
                    psItem.setInt(1, orderId);
                    psItem.setInt(2, item.getId());
                    psItem.setInt(3, 1); // quantity set to 1 for simplicity
                    psItem.executeUpdate();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM orders WHERE user_id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTableNumber(rs.getInt("table_number"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setTotalPrice(rs.getDouble("total_price"));
                order.setItems(getOrderItems(order.getId()));
                list.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private static List<MenuItem> getOrderItems(int orderId) {
        List<MenuItem> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT mi.* FROM order_details od JOIN menu_items mi ON od.menu_item_id = mi.id WHERE od.order_id = ?"
            );
            ps.setInt(1, orderId);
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

    // 修改后的 deleteOrder 方法，先删除 order_details 表中的记录
    public static void deleteOrder(int orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBConnection.getConnection();

            // 先删除 order_details 表中的记录
            ps = conn.prepareStatement("DELETE FROM order_details WHERE order_id = ?");
            ps.setInt(1, orderId);
            ps.executeUpdate();

            // 再删除 orders 表中的记录
            ps = conn.prepareStatement("DELETE FROM orders WHERE id = ?");
            ps.setInt(1, orderId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
