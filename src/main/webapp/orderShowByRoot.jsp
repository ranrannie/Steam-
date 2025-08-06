<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 订单管理 管理员界面</title>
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
      --steam-gold: #ffd700;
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
      margin: 40px auto;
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

    /* 订单卡片容器 */
    .orders-container {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
      gap: 25px;
      margin-bottom: 50px;
    }

    /* 订单卡片 */
    .order-card {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 25px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
      transition: all 0.3s ease;
      position: relative;
      overflow: hidden;
    }

    .order-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
      background: rgba(38, 59, 77, 0.85);
      border-color: var(--steam-blue);
    }

    .order-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, var(--steam-blue), var(--steam-green));
    }

    /* 订单头部 */
    .order-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 1px solid rgba(128, 184, 240, 0.2);
    }

    .order-id {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
    }

    .order-date {
      font-size: 14px;
      color: #8ca0b3;
    }

    /* 订单状态 */
    .order-status {
      display: inline-block;
      padding: 6px 12px;
      border-radius: 2px;
      font-size: 14px;
      font-weight: 600;
      margin-bottom: 15px;
    }

    .status-pending {
      background: rgba(255, 165, 0, 0.2);
      color: #ffa500;
    }

    .status-shipped {
      background: rgba(26, 159, 255, 0.2);
      color: var(--steam-blue);
    }

    .status-completed {
      background: rgba(93, 186, 72, 0.2);
      color: var(--steam-green);
    }

    .status-cancelled {
      background: rgba(231, 76, 60, 0.2);
      color: var(--steam-red);
    }

    /* 订单内容 */
    .order-content {
      margin-bottom: 20px;
    }

    .order-item {
      display: flex;
      margin-bottom: 15px;
      align-items: center;
    }

    .order-image {
      width: 80px;
      height: 80px;
      border-radius: 4px;
      overflow: hidden;
      margin-right: 15px;
      background: #000;
    }

    .order-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .order-details {
      flex-grow: 1;
    }

    .order-game {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 5px;
    }

    .order-price {
      color: var(--steam-green);
      font-weight: 600;
    }

    /* 订单摘要 */
    .order-summary {
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 15px;
      margin-top: 15px;
      border: 1px dashed var(--steam-border);
    }

    .summary-row {
      display: flex;
      justify-content: space-between;
      margin-bottom: 8px;
    }

    .summary-label {
      color: var(--steam-text);
    }

    .summary-value {
      color: var(--steam-text-light);
      font-weight: 600;
    }

    .total-row {
      margin-top: 10px;
      padding-top: 10px;
      border-top: 1px solid var(--steam-border);
      font-size: 18px;
    }

    .total-label {
      color: var(--steam-text-light);
      font-weight: 600;
    }

    .total-value {
      color: var(--steam-gold);
      font-weight: 700;
    }

    /* 订单操作 */
    .order-actions {
      display: flex;
      gap: 10px;
      margin-top: 20px;
    }

    .action-btn {
      flex: 1;
      padding: 10px;
      text-align: center;
      border-radius: 2px;
      font-weight: 500;
      font-size: 14px;
      transition: all 0.2s ease;
      text-decoration: none;
      border: 1px solid transparent;
    }

    .view-btn {
      background: rgba(38, 81, 130, 0.7);
      color: #b3d9ff;
    }

    .view-btn:hover {
      background: rgba(58, 110, 170, 0.7);
      color: white;
      border-color: var(--steam-blue);
    }

    .track-btn {
      background: rgba(110, 80, 38, 0.7);
      color: #ffd49a;
    }

    .track-btn:hover {
      background: rgba(140, 100, 48, 0.7);
      color: #ffebc6;
      border-color: #ffb86b;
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

    /* 空状态提示 */
    .empty-orders {
      text-align: center;
      padding: 50px;
      background: rgba(38, 59, 77, 0.5);
      border-radius: 4px;
      border: 1px dashed var(--steam-border);
    }

    .empty-icon {
      font-size: 64px;
      color: rgba(128, 184, 240, 0.3);
      margin-bottom: 20px;
    }

    .empty-title {
      font-size: 24px;
      color: var(--steam-text-light);
      margin-bottom: 15px;
    }

    .empty-message {
      color: var(--steam-text);
      margin-bottom: 30px;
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

    /* 响应式设计 */
    @media (max-width: 992px) {
      .orders-container {
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 20px;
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
      .orders-container {
        grid-template-columns: 1fr;
      }

      .order-actions {
        flex-direction: column;
      }

      .action-btn {
        width: 100%;
      }
    }

    /* Steam动画效果 */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .order-card {
      animation: fadeIn 0.5s ease-out forwards;
    }

    .order-card:nth-child(1) { animation-delay: 0.1s; }
    .order-card:nth-child(2) { animation-delay: 0.2s; }
    .order-card:nth-child(3) { animation-delay: 0.3s; }
    .order-card:nth-child(4) { animation-delay: 0.4s; }
  </style>
</head>
<body>
<%
  Object obj = request.getAttribute("list");
  ArrayList<HashMap<String,Object>> list = (ArrayList<HashMap<String,Object>>) obj;
  String uname = session.getAttribute("uname").toString();
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM</div>
  <div class="user-info">
    <span class="user-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="container">
  <h1 class="page-title">订单管理</h1>

  <% if (list.isEmpty()) { %>
  <div class="empty-orders">
    <div class="empty-icon">📦</div>
    <h2 class="empty-title">没有任何订单</h2>
  </div>
  <% } else { %>

  <div class="orders-container">
    <%
      for(HashMap<String,Object> map : list) {
        String status = map.get("state").toString();
        String statusClass = "status-pending";

        if (status.contains("已发货")) {
          statusClass = "status-shipped";
        } else if (status.contains("完成")) {
          statusClass = "status-completed";
        } else if (status.contains("未发货")) {
          statusClass = "status-cancelled";
        }
    %>
    <div class="order-card">
      <div class="order-header">
        <div class="order-id">订单 #<%= map.get("id") %></div>
        <div class="order-date">2023-07-25</div>
        <div>用户： #<%= map.get("uname")%></div>
      </div>

      <div class="order-status <%= statusClass %>"><%= map.get("state") %></div>

      <div class="order-content">
        <div class="order-item">
          <div class="order-image">
            <img src="img/<%= map.get("gpic") %>" alt="<%= map.get("gname") %>">
          </div>
          <div class="order-details">
            <div class="order-game"><%= map.get("gname") %></div>
            <div class="order-price">¥ <%= map.get("gprice") %></div>
          </div>
        </div>
      </div>

      <div class="order-summary">
        <div class="summary-row">
          <span class="summary-label">商品金额</span>
          <span class="summary-value">¥ <%= map.get("gprice") %></span>
        </div>
        <div class="summary-row">
          <span class="summary-label">运费</span>
          <span class="summary-value">¥ 0.00</span>
        </div>
        <div class="summary-row">
          <span class="summary-label">折扣</span>
          <span class="summary-value">- ¥ 0.00</span>
        </div>
        <div class="summary-row total-row">
          <span class="total-label">总计</span>
          <span class="total-value">¥ <%= map.get("gprice") %></span>
        </div>
      </div>

      <div class="order-actions">
        <a href="orderRoot?id=<%= map.get("id")%>&pd=<%=1%>&uname=<%=map.get("uname")%>&gname=<%=map.get("gname")%>" class="action-btn view-btn" >发货</a>
        <a href="orderRoot?id=<%= map.get("id")%>&pd=<%=2%>" class="action-btn track-btn">删除该订单</a>
      </div>
    </div>
    <% } %>
  </div>
  <% } %>

  <div class="bottom-nav">
    <a href="index.html" class="nav-link">返回登录</a>
    <a href="root_main.jsp" class="nav-link">返回管理员界面</a>
  </div>
</div>
</body>
</html>