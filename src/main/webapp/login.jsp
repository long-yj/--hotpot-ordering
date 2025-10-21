<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户登录</title>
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
            max-width: 400px;
        }
        .message {
            color: green;
            margin-bottom: 15px;
        }
        h2 {
            color: #cc3300; /* 深红色 */
        }
        form {
            margin-top: 20px;
        }
        input[type="text"], input[type="password"] {
            padding: 10px;
            margin: 10px 0;
            width: 100%;
            border: 1px solid #cc3300; /* 深红色 */
            border-radius: 5px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            padding: 10px 20px;
            background-color: #ff5733; /* 火锅红 */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String message = (String) session.getAttribute("message");
            if (message != null) {
        %>
            <div class="message"><%= message %></div>
        <%
                session.removeAttribute("message"); // 删除消息，以避免刷新页面时重复显示
            }
        %>
        <h2>用户登录</h2>
        <form action="LoginServlet" method="post">
            用户名: <input type="text" name="username" required/><br/>
            密码: <input type="password" name="password" required/><br/>
            <input type="submit" value="登录"/>
        </form>
    </div>
</body>
</html>
