<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 库</title>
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
      --steam-red: #e74c3c;
      --steam-yellow: #f9b32d;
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
      position: sticky;
      top: 0;
      z-index: 100;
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
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .username {
      font-size: 18px;
      color: var(--steam-text-light);
    }

    .logout {
      color: var(--steam-blue);
      text-decoration: none;
      font-weight: 600;
    }

    .logout:hover {
      text-decoration: underline;
    }

    /* 游戏库容器 */
    .library-container {
      max-width: 1500px;
      margin: 30px auto;
      padding: 0 20px;
    }

    .library-title {
      font-size: 36px;
      font-weight: 400;
      color: var(--steam-text-light);
      margin-bottom: 30px;
      padding-bottom: 15px;
      border-bottom: 1px solid rgba(128, 184, 240, 0.2);
      text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
    }

    /* 游戏网格布局 */
    .games-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 30px;
      margin-top: 20px;
    }

    /* 游戏卡片 */
    .game-card {
      background: var(--steam-card);
      border-radius: 4px;
      border: 1px solid var(--steam-border);
      overflow: hidden;
      transition: all 0.3s ease;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
      height: 100%;
      display: flex;
      flex-direction: column;
    }

    .game-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
      border-color: var(--steam-blue);
    }

    .game-image {
      width: 100%;
      height: 170px;
      overflow: hidden;
      position: relative;
    }

    .game-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.5s ease;
    }

    .game-card:hover .game-image img {
      transform: scale(1.05);
    }

    .game-content {
      padding: 20px;
      flex-grow: 1;
      display: flex;
      flex-direction: column;
    }

    .game-title {
      font-size: 22px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 10px;
      text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
    }

    .game-meta {
      margin-top: auto;
    }

    .game-type {
      display: inline-block;
      background: rgba(26, 159, 255, 0.2);
      color: var(--steam-blue);
      font-size: 14px;
      padding: 3px 10px;
      border-radius: 12px;
      margin-bottom: 15px;
    }

    .game-price {
      font-size: 24px;
      color: var(--steam-text-light);
      font-weight: 700;
      margin-top: 5px;
    }

    .free-tag {
      background: var(--steam-green);
      color: white;
      font-weight: 700;
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 16px;
    }

    /* 动作按钮 */
    .action-buttons {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
      gap: 10px;
    }

    .btn {
      flex: 1;
      text-align: center;
      padding: 10px 15px;
      border-radius: 4px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .play-btn {
      background: linear-gradient(90deg, var(--steam-green), #4aa336);
      color: white;
    }

    .play-btn:hover {
      background: linear-gradient(90deg, #4aa336, #3d8c2d);
      box-shadow: 0 0 15px rgba(93, 186, 72, 0.3);
    }

    .details-btn {
      background: linear-gradient(90deg, var(--steam-blue), #3ca0d0);
      color: white;
    }

    .details-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.3);
    }

    /* 返回按钮 */
    .back-btn {
      display: inline-block;
      margin-top: 30px;
      padding: 12px 30px;
      background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
      border: none;
      border-radius: 4px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
    }

    .back-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
      transform: translateY(-2px);
    }

    /* 无游戏提示 */
    .no-games {
      text-align: center;
      padding: 50px 20px;
      color: var(--steam-text);
      font-size: 20px;
      grid-column: 1 / -1;
    }

    .no-games h3 {
      font-size: 24px;
      color: var(--steam-blue);
      margin-bottom: 20px;
    }

    /* 响应式设计 */
    @media (max-width: 1100px) {
      .games-grid {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      }
    }

    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        height: auto;
        padding: 15px 20px;
      }

      .games-grid {
        gap: 20px;
      }

      .game-title {
        font-size: 19px;
      }

      .game-price {
        font-size: 22px;
      }
    }

    @media (max-width: 480px) {
      .games-grid {
        grid-template-columns: 1fr;
      }

      .library-title {
        font-size: 28px;
        margin-bottom: 20px;
      }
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
    <span class="username">欢迎，<%= uname %></span>
  </div>
</div>

<div class="library-container">
  <h1 class="library-title">我的游戏库</h1>

  <div class="games-grid">
    <% if (list.isEmpty()) { %>
    <div class="no-games">
      <h3>您的游戏库空空如也</h3>
      <p>返回商城挑选您心仪的游戏</p>
    </div>
    <% } else { %>
    <% for (HashMap<String, Object> item : list) {
      String gpic = (String) item.get("gpic");
      String gname = (String) item.get("gname");
      String gtype = (String) item.get("gtype");
      Object gpriceObj = item.get("gprice");
      String priceDisplay = "免费";

      // 如果有价格且大于0，则显示价格
      if (gpriceObj != null) {
        try {
          double gprice = (double) item.get("gprice");
          if (gprice > 0) {
            priceDisplay = String.format("¥%.2f", gprice);
          }
        } catch (ClassCastException e) {
          // 如果类型转换失败，则视为免费
          priceDisplay = "免费";
        }
      }
    %>
    <div class="game-card">
      <div class="game-image">
        <img src="img/<%= gpic %>" alt="<%= gname %>">
      </div>
      <div class="game-content">
        <h3 class="game-title"><%= gname %></h3>
        <div class="game-meta">
          <div class="game-type"><%= gtype %></div>

        </div>
        <div class="action-buttons">
          <a href="#" class="btn play-btn">开始游戏</a>

        </div>
      </div>
    </div>
    <% } %>
    <% } %>
  </div>

  <a href="user_main.jsp" class="back-btn">返回用户界面</a>
</div>
</body>
</html>