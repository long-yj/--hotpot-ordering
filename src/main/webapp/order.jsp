<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, com.example.beans.MenuItem"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>点单页面</title>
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
            max-height: 90%;
            overflow-y: auto;
        }
        h2 {
            color: #cc3300; /* 深红色 */
            margin-bottom: 20px;
        }
        form {
            margin-top: 20px;
        }
        input[type="number"] {
            padding: 10px;
            margin: 10px 0;
            width: 100%;
            border: 1px solid #cc3300; /* 深红色 */
            border-radius: 5px;
            box-sizing: border-box;
        }
        .menu-list {
            max-height: 300px;
            overflow-y: auto;
            margin: 0;
            padding: 0;
            list-style: none;
        }
        .menu-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 10px 0;
            padding: 10px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
        }
        .menu-item button {
            padding: 5px 10px;
            background-color: #ff5733; /* 火锅红 */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .menu-item button:hover {
            background-color: #cc3300; /* 深红色 */
        }
        .menu-item input[type="number"] {
            width: 50px;
            text-align: center;
        }
        .action-buttons {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            gap: 10px; /* 增加按钮间距 */
        }
        .action-buttons input[type="submit"], .action-buttons a {
            flex: 1; /* 确保两个按钮同宽 */
            padding: 10px 20px;
            background-color: #ff5733; /* 火锅红 */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            text-align: center;
            text-decoration: none;
            font-size: 1em; /* 确保字体大小一致 */
        }
        .action-buttons input[type="submit"]:hover, .action-buttons a:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
    <script>
        function increaseQuantity(id) {
            var quantityInput = document.getElementById("quantity_" + id);
            quantityInput.value = parseInt(quantityInput.value) + 1;
        }

        function decreaseQuantity(id) {
            var quantityInput = document.getElementById("quantity_" + id);
            if (quantityInput.value > 0) {
                quantityInput.value = parseInt(quantityInput.value) - 1;
            }
        }
    </script>
</head>
<body>
    <div class="container">
        <h2>火锅点单</h2>
        <form action="OrderServlet" method="post">
            桌号: <input type="number" name="tableNumber" required/><br/><br/>
            <ul class="menu-list">
                <%
                    List<MenuItem> menuItems = (List<MenuItem>) request.getAttribute("menuItems");
                    if (menuItems != null && !menuItems.isEmpty()) {
                        for (MenuItem item : menuItems) {
                %>
                            <li class="menu-item">
                                <div>
                                    <strong><%= item.getName() %></strong><br/>
                                    <span><%= item.getDescription() %></span><br/>
                                    <span>￥<%= item.getPrice() %></span>
                                </div>
                                <div>
                                    <button type="button" onclick="decreaseQuantity(<%= item.getId() %>)">-</button>
                                    <input type="number" id="quantity_<%= item.getId() %>" name="quantity_<%= item.getId() %>" value="0" min="0" readonly/>
                                    <button type="button" onclick="increaseQuantity(<%= item.getId() %>)">+</button>
                                </div>
                            </li>
                <%
                        }
                    } else {
                        out.println("<li>没有菜单项可显示。</li>");
                    }
                %>
            </ul>
            <br/>
            <div class="action-buttons">
                <input type="submit" value="提交订单"/>
                <a href="welcome.jsp">退出</a>
            </div>
        </form>
    </div>
</body>
</html>
