package com.example.servlets;

import com.example.beans.User;
import com.example.beans.MenuItem;
import com.example.beans.Order;
import com.example.dao.MenuItemDao;
import com.example.dao.OrderDao;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.util.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String tableNumberStr = request.getParameter("tableNumber");
        if (tableNumberStr == null || tableNumberStr.isEmpty()) {
            response.getWriter().print("缺少桌号参数，请重试。");
            return;
        }

        int tableNumber = Integer.parseInt(tableNumberStr);
        session.setAttribute("tableNumber", tableNumber); // 将桌号存储到会话中

        List<MenuItem> allMenuItems = MenuItemDao.getAllMenuItems();
        List<MenuItem> orderedItems = new ArrayList<>();
        double totalPrice = 0.0;
        boolean anyItemSelected = false; // 添加一个标志来检查是否有选择任何菜品

        for (MenuItem item : allMenuItems) {
            String quantityStr = request.getParameter("quantity_" + item.getId());
            if (quantityStr != null && !quantityStr.isEmpty()) {
                int quantity = Integer.parseInt(quantityStr);
                if (quantity > 0) {
                    anyItemSelected = true; // 如果有选择菜品，则将标志设置为 true
                    for (int i = 0; i < quantity; i++) {
                        orderedItems.add(item);
                    }
                    totalPrice += item.getPrice() * quantity;
                }
            }
        }

        if (!anyItemSelected) { // 如果没有选择任何菜品，返回错误消息并设置响应状态
            response.sendRedirect("errorPage.jsp");
            return;
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTableNumber(tableNumber);
        order.setOrderStatus("正在处理");
        order.setTotalPrice(totalPrice);
        order.setItems(orderedItems);

        int status = OrderDao.saveOrder(order);
        if (status > 0) {
            response.sendRedirect("orderConfirmation.jsp"); // 订单保存成功后重定向到订单确认页面
        } else {
            response.getWriter().print("订单提交失败，请重试。");
        }
    }
}
