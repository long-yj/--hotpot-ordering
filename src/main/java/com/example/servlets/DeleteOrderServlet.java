package com.example.servlets;

import com.example.dao.OrderDao;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/DeleteOrderServlet")
public class DeleteOrderServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr != null) {
            int orderId = Integer.parseInt(orderIdStr);
            OrderDao.deleteOrder(orderId);
        }
        response.sendRedirect("ViewOrdersServlet"); // 删除订单后重定向到查看订单页面
    }
}
