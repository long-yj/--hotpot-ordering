<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单确认</title>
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
        }
        p {
            color: #333;
        }
        a {
            text-decoration: none;
            color: #fff;
            background-color: #ff5733; /* 火锅红 */
            padding: 10px 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        a:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>订单提交成功</h2>
        <p>您的订单已成功提交，我们正在处理您的订单。</p>
        <a href="welcome.jsp">返回首页</a>
    </div>
</body>
</html>
