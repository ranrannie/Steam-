<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 购物车</title>
  <style>
    /* Steam风格全局样式 */
    :root {
      --steam-dark: #171d25;
      --steam-darker: #0e141b;
      --steam-blue: #1a9fff;
      --steam-blue-hover: #67c1f5;
      --steam-card: rgba(38, 59, 77, 0.7);
      --steam-border: #2a4466;
      --steam-text: #c6d4df;
      --steam-text-light: #ffffff;
      --steam-accent: #67c1f5;
      --steam-green: #5dba48;
      --steam-orange: #ffa500;
      --steam-red: #e74c3c;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Motiva Sans', 'Segoe UI', Arial, sans-serif;
    }

    body {
      background: linear-gradient(180deg, var(--steam-darker) 0%, var(--steam-dark) 100%);
      color: var(--steam-text);
      line-height: 1.6;
      min-height: 100vh;
    }

    /* Steam顶部导航栏 */
    .steam-header {
      background: linear-gradient(90deg, var(--steam-dark) 0%, var(--steam-darker) 100%);
      padding: 0 30px;
      height: 80px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      border-bottom: 1px solid var(--steam-border);
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
    }

    .steam-logo {
      font-size: 32px;
      font-weight: 800;
      color: var(--steam-text-light);
      letter-spacing: 0.5px;
      text-shadow: 0 0 10px rgba(128, 184, 240, 0.5);
      background: linear-gradient(90deg, var(--steam-blue), #67c1f5);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      padding-left: 5px;
    }

    .user-info {
      background: rgba(23, 40, 60, 0.7);
      padding: 8px 18px;
      border-radius: 3px;
      font-weight: 600;
      color: var(--steam-text-light);
      border: 1px solid rgba(128, 184, 240, 0.2);
      font-size: 15px;
      display: flex;
      align-items: center;
    }

    .user-icon {
      margin-right: 8px;
      font-size: 18px;
    }

    /* 主容器 */
    .container {
      max-width: 1200px;
      margin: 30px auto;
      padding: 0 30px;
    }

    /* 页面标题 */
    .page-title {
      font-size: 32px;
      font-weight: 400;
      color: var(--steam-accent);
      margin-bottom: 30px;
      padding-bottom: 15px;
      position: relative;
    }

    .page-title::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      width: 200px;
      height: 2px;
      background: linear-gradient(90deg, var(--steam-blue), transparent);
      border-radius: 1px;
    }

    /* 购物车内容 */
    .cart-container {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 30px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
      margin-bottom: 40px;
    }

    /* 购物车为空样式 */
    .empty-cart {
      text-align: center;
      padding: 50px 20px;
    }

    .empty-cart-icon {
      font-size: 64px;
      color: rgba(255, 255, 255, 0.2);
      margin-bottom: 20px;
    }

    .empty-cart-title {
      font-size: 24px;
      color: var(--steam-text-light);
      margin-bottom: 15px;
    }

    .empty-cart-message {
      color: var(--steam-text);
      margin-bottom: 30px;
      max-width: 500px;
      margin-left: auto;
      margin-right: auto;
    }

    .shop-btn {
      display: inline-block;
      padding: 12px 30px;
      background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
      border: none;
      border-radius: 2px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      text-decoration: none;
      transition: all 0.3s ease;
    }

    .shop-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
      transform: translateY(-2px);
    }

    /* 购物车列表 */
    .cart-items {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    .cart-item {
      display: flex;
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 20px;
      border: 1px solid var(--steam-border);
      transition: all 0.3s ease;
    }

    .cart-item:hover {
      border-color: var(--steam-blue);
      background: rgba(10, 25, 40, 0.4);
    }

    .item-image {
      width: 180px;
      height: 100px;
      border-radius: 4px;
      overflow: hidden;
      margin-right: 20px;
      flex-shrink: 0;
    }

    .item-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .item-details {
      flex-grow: 1;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }

    .item-name {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 10px;
    }

    .item-meta {
      display: flex;
      gap: 15px;
      margin-bottom: 10px;
    }

    .item-price {
      color: var(--steam-green);
      font-weight: 600;
    }

    .item-type {
      background: rgba(26, 159, 255, 0.2);
      color: var(--steam-blue);
      padding: 4px 10px;
      border-radius: 2px;
      font-size: 14px;
    }

    .item-actions {
      display: flex;
      gap: 10px;
    }

    .action-btn {
      padding: 8px 15px;
      text-decoration: none;
      border-radius: 2px;
      font-weight: 500;
      font-size: 14px;
      transition: all 0.2s ease;
      border: 1px solid transparent;
      cursor: pointer;
    }

    .checkout-btn {
      background: rgba(38, 81, 130, 0.7);
      color: #b3d9ff;
    }

    .checkout-btn:hover {
      background: rgba(58, 110, 170, 0.7);
      color: white;
      border-color: var(--steam-blue);
    }

    .delete-btn {
      background: rgba(110, 38, 46, 0.7);
      color: #ff9a9a;
    }

    .delete-btn:hover {
      background: rgba(140, 48, 56, 0.7);
      color: #ffc6c6;
      border-color: #ff6b6b;
    }

    /* 购物车摘要 */
    .cart-summary {
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 25px;
      border: 1px solid var(--steam-border);
      margin-top: 30px;
    }

    .summary-title {
      font-size: 20px;
      color: var(--steam-text-light);
      margin-bottom: 20px;
      padding-bottom: 10px;
      border-bottom: 1px solid var(--steam-border);
    }

    .summary-row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 15px;
    }

    .summary-label {
      color: var(--steam-text);
    }

    .summary-value {
      color: var(--steam-text-light);
      font-weight: 600;
    }

    .total-row {
      margin-top: 20px;
      padding-top: 20px;
      border-top: 1px solid var(--steam-border);
      font-size: 18px;
    }

    .total-label {
      color: var(--steam-text-light);
      font-weight: 600;
    }

    .total-value {
      color: var(--steam-green);
      font-weight: 700;
      font-size: 22px;
    }

    .checkout-all-btn {
      display: block;
      width: 100%;
      padding: 14px;
      background: linear-gradient(90deg, var(--steam-green), #4aa336);
      border: none;
      border-radius: 2px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      margin-top: 20px;
      text-align: center;
      text-decoration: none;
    }

    .checkout-all-btn:hover {
      background: linear-gradient(90deg, #4aa336, #3d8c2d);
      box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
      transform: translateY(-2px);
    }

    /* 底部导航 */
    .bottom-nav {
      display: flex;
      justify-content: center;
      gap: 25px;
      margin-top: 40px;
      margin-bottom: 50px;
    }

    .nav-link {
      padding: 12px 30px;
      text-decoration: none;
      border-radius: 2px;
      font-weight: 600;
      color: var(--steam-text-light);
      background: rgba(38, 59, 77, 0.7);
      border: 1px solid var(--steam-border);
      transition: all 0.3s ease;
    }

    .nav-link:hover {
      background: rgba(58, 94, 137, 0.5);
      border-color: var(--steam-blue);
      transform: translateY(-3px);
    }

    /* 响应式设计 */
    @media (max-width: 992px) {
      .cart-item {
        flex-direction: column;
      }

      .item-image {
        width: 100%;
        height: 180px;
        margin-right: 0;
        margin-bottom: 15px;
      }

      .item-actions {
        margin-top: 15px;
      }
    }

    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        flex-wrap: wrap;
        height: auto;
        padding: 15px 20px;
      }

      .container {
        padding: 0 20px;
      }

      .cart-container {
        padding: 20px;
      }

      .page-title {
        font-size: 28px;
      }

      .bottom-nav {
        flex-direction: column;
        align-items: center;
        gap: 15px;
      }
    }

    @media (max-width: 480px) {
      .item-meta {
        flex-direction: column;
        gap: 5px;
      }

      .item-actions {
        flex-direction: column;
        gap: 10px;
      }

      .action-btn {
        width: 100%;
        text-align: center;
      }
    }


    /* 在现有样式的基础上添加 */
    .checkout-all-btn {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }

    .icon-cart {
      display: inline-block;
      width: 20px;
      height: 20px;
      background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="white"><path d="M17 18a2 2 0 012 2 2 2 0 01-2 2 2 2 0 01-2-2c0-1.11.89-2 2-2zM1 2h3.27l.94 2H20a1 1 0 011 1c0 .17-.05.34-.12.5l-3.58 6.47c-.34.61-1 1.03-1.75 1.03H8.1l-.9 1.63-.03.12c0 .14.11.25.25.25H19v2H7a2 2 0 01-2-2c0-.35.09-.68.24-.96l1.36-2.45L3 4H1V2zm6 16a2 2 0 012 2 2 2 0 01-2 2 2 2 0 01-2-2c0-1.11.89-2 2-2z"/></svg>');
    }
  </style>
</head>
<body>
<%
  // 1. 获取购物车数据和用户信息
  Object obj = request.getAttribute("list");
  ArrayList<HashMap<String,Object>> list = (obj != null) ? (ArrayList<HashMap<String,Object>>) obj : new ArrayList<>();
  String uname = (String) session.getAttribute("uname");

  // 2. 处理未登录情况
  if (uname == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM</div>
  <div class="user-info">
    <span class="user-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="container">
  <h1 class="page-title">购物车</h1>

  <div class="cart-container">
    <%-- 3. 处理空购物车 --%>
    <% if (list.isEmpty()) { %>
    <div class="empty-cart">
      <div class="empty-cart-icon">🛒</div>
      <h2 class="empty-cart-title">您的购物车是空的</h2>
      <p class="empty-cart-message">浏览 Steam 商店，寻找您喜欢的游戏，添加到购物车后它们会显示在这里</p>
      <a href="showCC" class="shop-btn">浏览游戏商店</a>
    </div>
    <% } else { %>
    <div class="cart-items">
      <%-- 4. 渲染购物车列表 --%>
      <%
        double total = 0;
        for(HashMap<String,Object> item : list) {
          double price = Double.parseDouble(item.get("gprice").toString());
          total += price;
      %>
      <div class="cart-item">
        <div class="item-image">
          <img src="img/<%= item.get("gpic") %>" alt="<%= item.get("gname") %>">
        </div>

        <div class="item-details">
          <div>
            <h3 class="item-name"><%= item.get("gname") %></h3>
            <div class="item-meta">
              <div class="item-price">¥ <%= item.get("gprice") %></div>
              <div class="item-type"><%= item.get("gtype") %></div>
            </div>
          </div>

          <div class="item-actions">
            <form action="orderC" method="post">
              <input type="hidden" name="id" value="<%= item.get("gid") %>">
              <input type="hidden" name="cartId" value="<%= item.get("id") %>">
              <input type="hidden" name="uname" value="<%= uname %>">
              <input type="hidden" name="gname" value="<%= item.get("gname") %>">
              <input type="hidden" name="gprice" value="<%= item.get("gprice") %>">
              <input type="hidden" name="gpic" value="<%= item.get("gpic") %>">
              <button type="submit" class="action-btn checkout-btn">结算</button>
            </form>

            <form action="deleteCartC" method="post">
              <input type="hidden" name="cartId" value="<%= item.get("id") %>">
              <button type="submit" class="action-btn delete-btn">删除</button>
            </form>
          </div>
        </div>
      </div>
      <% } %>
    </div>

    <div class="cart-summary">
      <h3 class="summary-title">购物车摘要</h3>

      <div class="summary-row">
        <span class="summary-label">商品数量</span>
        <span class="summary-value"><%= list.size() %> 件</span>
      </div>

      <div class="summary-row">
        <span class="summary-label">商品总价</span>
        <span class="summary-value">¥ <%= String.format("%.2f", total) %></span>
      </div>

      <div class="summary-row">
        <span class="summary-label">折扣</span>
        <span class="summary-value">- ¥ 0.00</span>
      </div>

      <div class="summary-row total-row">
        <span class="total-label">总计</span>
        <span class="total-value">¥ <%= String.format("%.2f", total) %></span>
      </div>

      <div class="cart-summary">
        <form action="checkoutAll" method="post">
          <% session.setAttribute("gameList", list); %>
          <input type="hidden" name="uname" value="<%=uname%>">
          <button type="submit" class="checkout-all-btn">
            <i class="icon-cart"></i> 一键结算全部游戏
          </button>
        </form>
      </div>
    </div>
    <% } %>
  </div>

  <div class="bottom-nav">
    <a href="user_main.jsp" class="nav-link">返回首页</a>
    <a href="showCC" class="nav-link">继续购物</a>
  </div>
</div>
</body>
</html>