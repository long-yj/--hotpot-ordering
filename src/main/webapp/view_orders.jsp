<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, com.example.beans.Order, com.example.beans.MenuItem"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>查看订单</title>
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
            max-width: 800px;
            max-height: 90%;
            overflow-y: auto;
        }
        h2 {
            color: #cc3300; /* 深红色 */
            margin-bottom: 20px;
        }
        ul {
            padding: 0;
            list-style: none;
            text-align: left;
        }
        .order-item {
            margin: 20px 0;
            padding: 20px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
            position: relative; /* 使按钮相对于订单框定位 */
        }
        .menu-item {
            margin-left: 20px;
        }
        .order-item form {
            display: inline;
        }
        .order-item input[type="submit"] {
            padding: 5px 10px;
            background-color: #ff5733; /* 火锅红 */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-left: 10px;
            position: absolute; /* 绝对定位 */
            right: 20px; /* 离右边框20px */
            top: 50%; /* 垂直居中 */
            transform: translateY(-50%); /* 修正偏移 */
        }
        .order-item input[type="submit"]:hover {
            background-color: #cc3300; /* 深红色 */
        }
        a {
            text-decoration: none;
            color: #fff;
            background-color: #ff5733; /* 火锅红 */
            padding: 10px 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
            display: inline-block;
            margin-top: 20px;
        }
        a:hover {
            background-color: #cc3300; /* 深红色 */
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>您的订单</h2>
        <ul>
            <%
                List<Order> orders = (List<Order>) request.getAttribute("orders");
                if (orders != null && !orders.isEmpty()) {
                    for (Order order : orders) {
            %>
                        <li class="order-item">
                            <div>订单号: <%= order.getId() %> - 桌号: <%= order.getTableNumber() %> - 状态: <%= order.getOrderStatus() %> - 总价: ￥<%= order.getTotalPrice() %></div>
                            <ul>
                                <%
                                    for (MenuItem item : order.getItems()) {
                                %>
                                        <li class="menu-item"><%= item.getName() %> - <%= item.getDescription() %> - ￥<%= item.getPrice() %></li>
                                <%
                                    }
                                %>
                            </ul>
                            <form action="DeleteOrderServlet" method="get">
                                <input type="hidden" name="orderId" value="<%= order.getId() %>"/>
                                <input type="submit" value="删除订单"/>
                            </form>
                        </li>
            <%
                    }
                } else {
                    out.println("<li>没有订单。</li>");
                }
            %>
        </ul>
        <a href="welcome.jsp">退出</a> <!-- 退出按钮 -->
    </div>
</body>
</html>
