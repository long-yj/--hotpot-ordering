package com.example.servlets;

import com.example.beans.User;
import com.example.dao.UserDao;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User u = UserDao.getUser(username, password);
        if (u != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", u);
            
            // 设置cookie
            Cookie userCookie = new Cookie("user", username + ":" + password);
            userCookie.setMaxAge(60 * 60 * 24 * 7); // 设置cookie有效期为7天
            response.addCookie(userCookie);
            
            response.sendRedirect("welcome.jsp");
        } else {
            out.print("用户名或密码错误!");
            request.getRequestDispatcher("login.jsp").include(request, response);
        }

        out.close();
    }
}
