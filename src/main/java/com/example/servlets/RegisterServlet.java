package com.example.servlets;

import com.example.beans.User;
import com.example.dao.UserDao;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User u = new User();
        u.setUsername(username);
        u.setPassword(password);

        int status = UserDao.save(u);
        if (status > 0) {
            HttpSession session = request.getSession();
            session.setAttribute("message", "注册成功，请登录！");
            response.sendRedirect("login.jsp");
        } else {
            request.setAttribute("errorMessage", "注册失败，请重试!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
