<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>错误页面</title>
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
        }
        p {
            font-size: 1.2em;
            color: #333;
            margin-bottom: 20px;
        }
        a {
            text-decoration: none;
            color: #fff;
            background-color: #ff5733; /* 火锅红 */
            padding: 10px 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
            display: inline-block;
            font-size: 1.1em;
        }
        a:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>操作失败</h2>
        <p>没有选择任何菜品，请重试。</p>
        <a href="MenuServlet">重新点单</a>
    </div>
</body>
</html>
