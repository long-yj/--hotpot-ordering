<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.example.beans.User"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>欢迎使用火锅点单系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #fff5e6; /* 柔和的橙色背景 */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            padding: 20px;
            color: #333;
        }
        .container {
            text-align: center;
            border: 2px solid #ff5733; /* 火锅红 */
            padding: 20px;
            border-radius: 10px;
            background-color: #ffe6e6; /* 浅红色 */
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 80%;
            max-width: 600px;
        }
        h2 {
            color: #cc3300; /* 深红色 */
            margin-bottom: 20px;
            font-size: 2.5em;
            font-weight: bold;
        }
        p {
            color: #333;
            font-size: 1.2em;
            margin-bottom: 20px;
        }
        .welcome {
            font-size: 1.5em;
            font-weight: bold;
            color: #cc3300; /* 深红色 */
            margin-bottom: 30px; /* 增加间距 */
        }
        ul {
            padding: 0;
            list-style: none;
            margin: 20px 0;
        }
        ul li {
            margin: 15px 0; /* 调整间距 */
        }
        ul li a {
            text-decoration: none;
            color: #fff;
            background-color: #ff5733; /* 火锅红 */
            padding: 10px 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
            font-size: 1.1em;
            display: inline-block;
        }
        ul li a:hover {
            background-color: #cc3300; /* 深红色 */
        }
        .logout-form {
            margin-top: 20px;
        }
        .logout-form input[type="submit"] {
            padding: 10px 20px;
            background-color: #ff5733; /* 火锅红 */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            font-size: 1.1em;
        }
        .logout-form input[type="submit"]:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>欢迎使用火锅点单系统</h2>
        <%
            User user = (User)session.getAttribute("user");
            if (user != null) {
        %>
            <p class="welcome">欢迎, <%= user.getUsername() %>!</p>
        <%
            } else {
                response.sendRedirect("login.jsp");
            }
        %>
        <ul>
            <li><a href="MenuServlet">点单</a></li>
            <li><a href="ViewOrdersServlet">查看订单</a></li>
        </ul>
        <form action="LogoutServlet" method="get" class="logout-form">
            <input type="submit" value="退出"/>
        </form>
    </div>
</body>
</html>
