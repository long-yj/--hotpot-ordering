package com.example.filters;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebFilter;
import com.example.beans.User;
import com.example.dao.UserDao;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(true);

        String contextPath = httpRequest.getContextPath();
        String loginURI = contextPath + "/login.jsp";
        String requestURI = httpRequest.getRequestURI();

        // 处理根路径和index.html的请求
        if (requestURI.equals(contextPath + "/") || requestURI.equals(contextPath + "/index.html")) {
            chain.doFilter(request, response);
            return;
        }

        // 如果请求是登录页面，进行检测
        if (requestURI.equals(loginURI)) {
            // 检查是否存在保存的cookie
            Cookie[] cookies = httpRequest.getCookies();
            if (cookies != null) {
                for (Cookie cookie : cookies) {
                    if (cookie.getName().equals("user")) {
                        String[] userInfo = cookie.getValue().split(":");
                        String username = userInfo[0];
                        String password = userInfo[1];

                        // 从数据库获取用户信息并自动登录
                        User user = UserDao.getUser(username, password);
                        if (user != null) {
                            session.setAttribute("user", user);
                            // 日志输出
                            System.out.println("自动登录成功: " + username);
                            // 自动登录后重定向到首页或其他页面
                            httpResponse.sendRedirect(contextPath + "/welcome.jsp");
                            return;
                        } else {
                            // 日志输出
                            System.out.println("自动登录失败: 用户信息无效");
                        }
                        break;
                    }
                }
            } else {
                // 日志输出
                System.out.println("没有找到用户的Cookie");
            }

            // 如果没有cookie或自动登录失败，继续显示登录页面
            chain.doFilter(request, response);
            return;
        }

        // 对其他请求进行处理
        if (session.getAttribute("user") != null || requestURI.contains("register.jsp") || 
            requestURI.contains("LoginServlet") || requestURI.contains("RegisterServlet") || 
            requestURI.endsWith(".css") || requestURI.endsWith(".js")) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendRedirect(loginURI);
        }
    }

    @Override
    public void destroy() {
    }
}
