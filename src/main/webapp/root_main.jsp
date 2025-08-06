<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 管理员面板</title>
  <style>
    /* Steam风格全局变量与基础样式 */
    :root {
      --steam-dark: #171d25;
      --steam-darker: #0e141b;
      --steam-blue: #1a9fff;
      --steam-blue-dark: #1991e6;
      --steam-green: #5ba32b;
      --steam-card: rgba(38, 59, 77, 0.7);
      --steam-border: #2a4466;
      --steam-text: #c6d4df;
      --steam-text-light: #ffffff;
      --steam-accent: #67c1f5;
      --danger-color: #e74c3c;
      --danger-hover: #c0392b;
      --shadow-steam: 0 0 15px rgba(16, 88, 135, 0.5);
      --transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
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
      padding: 0;
      margin: 0;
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

    .admin-info {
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

    .admin-icon {
      margin-right: 8px;
      font-size: 18px;
    }

    /* 主容器 */
    .admin-container {
      max-width: 1200px;
      margin: 30px auto;
      padding: 0 30px;
    }

    /* 头部区域 */
    .content-header {
      padding: 20px 0 30px;
      margin-bottom: 20px;
      position: relative;
    }

    .admin-title {
      font-size: 2.2rem;
      font-weight: 400;
      color: var(--steam-accent);
      position: relative;
      padding-bottom: 15px;
    }

    .admin-title::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      width: 200px;
      height: 2px;
      background: linear-gradient(90deg, var(--steam-blue), transparent);
      border-radius: 1px;
    }

    .admin-subtitle {
      font-size: 1.1rem;
      color: var(--steam-text);
      max-width: 600px;
      line-height: 1.5;
      margin-top: 10px;
      opacity: 0.8;
    }

    /* Steam风格卡片导航 */
    .admin-nav {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 25px;
      margin-top: 15px;
    }

    .admin-card {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 30px 25px;
      position: relative;
      overflow: hidden;
      border: 1px solid var(--steam-border);
      transition: var(--transition);
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
      backdrop-filter: blur(3px);
      height: 100%;
      display: flex;
      flex-direction: column;
    }

    .admin-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, var(--steam-blue), var(--steam-green));
    }

    .admin-card:hover {
      transform: translateY(-8px);
      box-shadow: var(--shadow-steam);
      border-color: rgba(26, 159, 255, 0.5);
      background: rgba(38, 59, 77, 0.85);
    }

    .admin-card-icon {
      font-size: 2.5rem;
      color: var(--steam-blue);
      margin-bottom: 15px;
    }

    .admin-link {
      text-decoration: none;
      font-size: 1.3rem;
      font-weight: 600;
      color: var(--steam-text-light);
      display: block;
      transition: var(--transition);
      margin-bottom: 15px;
      position: relative;
      z-index: 2;
    }

    .admin-card:hover .admin-link {
      color: var(--steam-blue);
    }

    .admin-card-desc {
      font-size: 0.95rem;
      color: var(--steam-text);
      margin-top: 8px;
      opacity: 0.85;
      line-height: 1.5;
      flex-grow: 1;
    }

    .order-card .admin-card-icon {
      color: #ffa500;
    }

    .danger-card {
      background: rgba(73, 32, 38, 0.7);
    }

    .danger-card::before {
      background: linear-gradient(90deg, var(--danger-color), #ff6b5c);
    }

    .danger-card .admin-card-icon {
      color: #ff6b5c;
    }

    .danger-card:hover {
      background: rgba(73, 32, 38, 0.85);
    }

    /* 响应式设计 */
    @media (max-width: 992px) {
      .steam-header {
        padding: 0 20px;
      }

      .admin-nav {
        grid-template-columns: 1fr 1fr;
        gap: 20px;
      }
    }

    @media (max-width: 768px) {
      .admin-nav {
        grid-template-columns: 1fr;
      }

      .admin-info {
        padding: 6px 12px;
        font-size: 14px;
      }

      .admin-title {
        font-size: 1.8rem;
        padding-bottom: 10px;
      }

      .admin-subtitle {
        font-size: 1rem;
      }
    }

    /* Steam风格动画效果 */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .admin-card {
      animation: fadeIn 0.5s ease-out forwards;
    }

    .admin-card:nth-child(1) { animation-delay: 0.1s; }
    .admin-card:nth-child(2) { animation-delay: 0.2s; }
    .admin-card:nth-child(3) { animation-delay: 0.3s; }
    .admin-card:nth-child(4) { animation-delay: 0.4s; }
  </style>
</head>
<body>
<%
  String uname = "";
  if(session.getAttribute("uname") != null){
    uname = session.getAttribute("uname").toString();
  }else{
    uname = request.getAttribute("uname").toString();
    session.setAttribute("uname",uname);
  }
%>

<!-- Steam顶部导航 -->
<div class="steam-header">
  <div class="steam-logo">STEAM 管理平台</div>
  <div class="admin-info">
    <span class="admin-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="admin-container">
  <!-- 内容头部 -->
  <div class="content-header">
    <h1 class="admin-title">管理员控制台</h1>
    <p class="admin-subtitle">
      管理游戏库、订单和平台内容，确保玩家获得最佳体验
    </p>
  </div>

  <!-- 功能卡片区域 -->
  <div class="admin-nav">
    <!-- 添加游戏 -->
    <div class="admin-card">
      <div class="admin-card-icon">🎮</div>
      <a href="addGames.jsp" class="admin-link">添加游戏</a>
      <p class="admin-card-desc">
        向Steam平台添加新游戏，包括设置定价、游戏详情和媒体资源
      </p>
    </div>

    <!-- 管理游戏 -->
    <div class="admin-card">
      <div class="admin-card-icon">📋</div>
      <a href="showC" class="admin-link">管理游戏库</a>
      <p class="admin-card-desc">
        查看和编辑所有游戏信息、更新内容、管理折扣和特卖活动
      </p>
    </div>

    <!-- 管理订单 -->
    <div class="admin-card order-card">
      <div class="admin-card-icon">📦</div>
      <a href="orderShowByRoot" class="admin-link">管理订单</a>
      <p class="admin-card-desc">
        查看交易记录、处理退款请求、管理订阅服务和玩家支付方式
      </p>
    </div>

    <!-- 退出登录 -->
    <div class="admin-card danger-card">
      <div class="admin-card-icon">🚪</div>
      <a href="index.html" class="admin-link">退出平台</a>
      <p class="admin-card-desc">
        安全退出管理员控制台，确保您的账户信息安全
      </p>
    </div>
  </div>
</div>
</body>
</html>