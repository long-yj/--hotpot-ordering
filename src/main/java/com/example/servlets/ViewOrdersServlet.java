package com.example.servlets;

import com.example.beans.Order;
import com.example.beans.User; // 确保导入 User 类
import com.example.dao.OrderDao;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.util.*;

@WebServlet("/ViewOrdersServlet")
public class ViewOrdersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Order> orders = OrderDao.getOrdersByUserId(user.getId()); // 获取用户的订单列表
        request.setAttribute("orders", orders);
        RequestDispatcher rd = request.getRequestDispatcher("view_orders.jsp");
        rd.forward(request, response);
    }
}
