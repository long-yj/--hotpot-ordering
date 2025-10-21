# 火锅点单系统 (Hotpot Ordering System)

一个基于Java Web技术栈开发的火锅餐厅点单管理系统，提供用户注册、登录、菜单浏览、订单管理和订单查看等功能。

## 🍲 项目简介

这是一个完整的火锅餐厅点单系统，采用传统的Java Web技术栈开发，包括JSP、Servlet、JDBC等技术。系统为火锅餐厅提供在线点单服务，用户可以注册账号、浏览菜单、下单并查看订单历史。

## ✨ 主要功能

### 用户管理
- **用户注册**: 新用户可以注册账号
- **用户登录**: 支持用户名密码登录
- **会话管理**: 使用Session和Cookie保持用户登录状态
- **用户注销**: 安全退出系统

### 菜单管理
- **菜单浏览**: 查看所有可用的火锅菜品
- **菜品详情**: 显示菜品名称、描述和价格
- **动态菜单**: 从数据库动态加载菜单项

### 订单管理
- **在线点单**: 选择菜品和数量进行下单
- **桌号管理**: 支持指定桌号
- **订单确认**: 下单后显示订单确认信息
- **订单查看**: 查看历史订单记录
- **订单删除**: 支持删除已下订单

### 系统特性
- **响应式设计**: 适配不同屏幕尺寸
- **火锅主题UI**: 采用火锅红色主题设计
- **数据持久化**: 使用MySQL数据库存储数据
- **错误处理**: 完善的错误页面和异常处理

## 🛠️ 技术栈

### 后端技术
- **Java**: 核心开发语言
- **Servlet**: Web请求处理
- **JSP**: 视图层技术
- **JDBC**: 数据库连接和操作
- **MySQL**: 关系型数据库

### 前端技术
- **HTML5**: 页面结构
- **CSS3**: 样式设计
- **JavaScript**: 交互功能
- **JSP**: 动态页面生成

### 开发工具
- **Maven**: 项目构建管理
- **Tomcat**: Web服务器
- **MySQL**: 数据库服务器

## 📁 项目结构

```
huoguo/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── example/
│       │           ├── beans/          # 实体类
│       │           │   ├── User.java
│       │           │   ├── MenuItem.java
│       │           │   └── Order.java
│       │           ├── dao/            # 数据访问层
│       │           │   ├── UserDao.java
│       │           │   ├── MenuItemDao.java
│       │           │   └── OrderDao.java
│       │           ├── servlets/       # 控制器层
│       │           │   ├── LoginServlet.java
│       │           │   ├── RegisterServlet.java
│       │           │   ├── MenuServlet.java
│       │           │   ├── OrderServlet.java
│       │           │   ├── ViewOrdersServlet.java
│       │           │   ├── DeleteOrderServlet.java
│       │           │   └── LogoutServlet.java
│       │           ├── filters/        # 过滤器
│       │           │   └── AuthenticationFilter.java
│       │           └── utils/          # 工具类
│       │               └── DBConnection.java
│       └── webapp/                     # Web资源
│           ├── WEB-INF/
│           │   └── lib/               # 依赖库
│           ├── index.html             # 首页
│           ├── login.jsp              # 登录页面
│           ├── register.jsp           # 注册页面
│           ├── welcome.jsp            # 欢迎页面
│           ├── order.jsp              # 点单页面
│           ├── orderConfirmation.jsp  # 订单确认页面
│           ├── view_orders.jsp        # 查看订单页面
│           └── errorPage.jsp          # 错误页面
└── build/                             # 编译输出目录
    └── classes/                       # 编译后的class文件
```

## 🗄️ 数据库设计

### 主要数据表

#### users 表
| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | INT | 主键，自增 |
| username | VARCHAR | 用户名 |
| password | VARCHAR | 密码 |

#### menu_items 表
| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | INT | 主键，自增 |
| name | VARCHAR | 菜品名称 |
| description | VARCHAR | 菜品描述 |
| price | DECIMAL | 菜品价格 |

#### orders 表
| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | INT | 主键，自增 |
| user_id | INT | 用户ID，外键 |
| table_number | INT | 桌号 |
| order_status | VARCHAR | 订单状态 |
| total_price | DECIMAL | 订单总价 |

#### order_details 表
| 字段名 | 类型 | 说明 |
|--------|------|------|
| order_id | INT | 订单ID，外键 |
| menu_item_id | INT | 菜品ID，外键 |
| quantity | INT | 数量 |

## 🚀 快速开始

### 环境要求
- Java 8 或更高版本
- Apache Tomcat 8.5 或更高版本
- MySQL 5.7 或更高版本
- Maven 3.6 或更高版本

### 安装步骤

1. **克隆项目**
   ```bash
   git clone <repository-url>
   cd huoguo
   ```

2. **数据库配置**
   - 创建MySQL数据库：`hotpotOrderingdb`
   - 创建数据表（参考数据库设计部分）
   - 修改 `DBConnection.java` 中的数据库连接信息：
     ```java
     conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotpotOrderingdb", "root", "your_password");
     ```

3. **添加依赖**
   - 将MySQL JDBC驱动添加到 `src/main/webapp/WEB-INF/lib/` 目录
   - 确保包含以下依赖：
     - `mysql-connector-java-8.0.x.jar`
     - `servlet-api-3.1.x.jar`
     - `jsp-api-2.3.x.jar`

4. **编译项目**
   ```bash
   mvn clean compile
   ```

5. **部署到Tomcat**
   - 将项目打包为WAR文件
   - 部署到Tomcat的webapps目录
   - 启动Tomcat服务器

6. **访问系统**
   - 打开浏览器访问：`http://localhost:8080/huoguo`
   - 注册新用户或使用现有账号登录

## 📱 使用说明

### 用户操作流程

1. **注册账号**
   - 访问首页，点击"注册"
   - 填写用户名和密码
   - 提交注册信息

2. **登录系统**
   - 在登录页面输入用户名和密码
   - 点击"登录"按钮

3. **浏览菜单**
   - 登录后点击"点单"
   - 查看所有可用菜品及其价格

4. **下单**
   - 输入桌号
   - 选择菜品和数量（使用+/-按钮调整）
   - 点击"提交订单"

5. **查看订单**
   - 点击"查看订单"查看历史订单
   - 可以删除不需要的订单

6. **退出系统**
   - 点击"退出"按钮安全退出

## 🎨 界面特色

- **火锅主题设计**: 采用红色系配色方案，符合火锅餐厅特色
- **响应式布局**: 适配桌面和移动设备
- **直观操作**: 简洁明了的用户界面
- **交互友好**: 支持数量增减按钮，操作便捷

## 🔧 配置说明

### 数据库连接配置
在 `src/main/java/com/example/utils/DBConnection.java` 中修改数据库连接参数：

```java
conn = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/hotpotOrderingdb", 
    "username", 
    "password"
);
```

### 服务器配置
- 默认端口：8080
- 上下文路径：/huoguo
- 会话超时：30分钟

## 🐛 已知问题

1. 密码未加密存储（建议使用BCrypt等加密算法）
2. 缺少输入验证和SQL注入防护
3. 没有管理员功能
4. 缺少订单状态管理

## 🔮 未来改进

- [ ] 添加密码加密功能
- [ ] 实现管理员后台管理
- [ ] 添加订单状态跟踪
- [ ] 支持在线支付功能
- [ ] 添加菜品图片展示
- [ ] 实现购物车功能
- [ ] 添加用户评价系统
- [ ] 支持多语言界面

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 👥 贡献

欢迎提交 Issue 和 Pull Request 来改进项目！

## 📞 联系方式

如有问题或建议，请通过以下方式联系：
- 邮箱：your-email@example.com
- GitHub：your-github-username

---

**注意**: 这是一个学习项目，请勿在生产环境中使用未经安全加固的版本。
