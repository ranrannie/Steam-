<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 游戏详情</title>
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
    .game-container {
      max-width: 1200px;
      margin: 40px auto;
      padding: 0 30px;
      display: flex;
      flex-direction: column;
    }

    /* 游戏详情区域 */
    .game-detail {
      display: flex;
      gap: 40px;
      margin-bottom: 50px;
    }

    /* 游戏图片区域 */
    .game-image-section {
      flex: 1;
      max-width: 700px;
    }

    .main-image {
      width: 100%;
      border-radius: 4px;
      overflow: hidden;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
      margin-bottom: 20px;
    }

    .main-image img {
      width: 100%;
      height: auto;
      display: block;
    }

    .thumbnail-container {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 15px;
    }

    .thumbnail {
      border-radius: 4px;
      overflow: hidden;
      cursor: pointer;
      transition: all 0.3s ease;
      border: 2px solid transparent;
    }

    .thumbnail:hover {
      transform: translateY(-5px);
      box-shadow: 0 5px 15px rgba(26, 159, 255, 0.3);
      border-color: var(--steam-blue);
    }

    .thumbnail img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    /* 游戏信息区域 */
    .game-info-section {
      flex: 1;
      max-width: 500px;
    }

    .game-title {
      font-size: 42px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 15px;
      line-height: 1.2;
    }

    .game-meta {
      display: flex;
      gap: 20px;
      margin-bottom: 30px;
      padding-bottom: 20px;
      border-bottom: 1px solid var(--steam-border);
    }

    .game-type {
      background: rgba(26, 159, 255, 0.2);
      color: var(--steam-blue);
      padding: 6px 15px;
      border-radius: 3px;
      font-size: 16px;
      font-weight: 600;
    }

    .game-price {
      font-size: 32px;
      font-weight: 700;
      color: var(--steam-green);
      margin-bottom: 30px;
    }

    .game-description {
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 25px;
      margin-bottom: 30px;
      border: 1px solid var(--steam-border);
      line-height: 1.8;
    }

    .game-actions {
      display: flex;
      gap: 20px;
      margin-top: 30px;
    }

    .action-btn {
      padding: 16px 30px;
      text-decoration: none;
      border-radius: 2px;
      font-weight: 600;
      font-size: 16px;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      text-align: center;
      min-width: 200px;
    }

    .cart-btn {
      background: linear-gradient(90deg, var(--steam-green), #4aa336);
      color: white;
    }

    .cart-btn:hover {
      background: linear-gradient(90deg, #4aa336, #3d8c2d);
      box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
      transform: translateY(-3px);
    }

    .back-btn {
      background: rgba(38, 81, 130, 0.7);
      color: #b3d9ff;
    }

    .back-btn:hover {
      background: rgba(58, 110, 170, 0.7);
      color: white;
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.3);
      transform: translateY(-3px);
    }

    /* 游戏特色 */
    .game-features {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 30px;
      border: 1px solid var(--steam-border);
      margin-bottom: 50px;
    }

    .section-title {
      font-size: 24px;
      color: var(--steam-accent);
      margin-bottom: 25px;
      padding-bottom: 10px;
      border-bottom: 1px solid var(--steam-border);
    }

    .features-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 25px;
    }

    .feature-card {
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 20px;
      border: 1px solid var(--steam-border);
      transition: all 0.3s ease;
    }

    .feature-card:hover {
      background: rgba(10, 25, 40, 0.5);
      border-color: var(--steam-blue);
      transform: translateY(-5px);
    }

    .feature-icon {
      font-size: 32px;
      color: var(--steam-blue);
      margin-bottom: 15px;
    }

    .feature-title {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 10px;
    }

    .feature-desc {
      color: var(--steam-text);
      line-height: 1.6;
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
    @media (max-width: 1200px) {
      .game-detail {
        flex-direction: column;
      }

      .game-image-section, .game-info-section {
        max-width: 100%;
      }
    }

    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        flex-wrap: wrap;
        height: auto;
        padding: 15px 20px;
      }

      .game-container {
        padding: 0 20px;
      }

      .game-title {
        font-size: 32px;
      }

      .game-actions {
        flex-direction: column;
        gap: 15px;
      }

      .action-btn {
        width: 100%;
      }

      .bottom-nav {
        flex-direction: column;
        align-items: center;
        gap: 15px;
      }
    }

    @media (max-width: 480px) {
      .game-title {
        font-size: 28px;
      }

      .game-price {
        font-size: 28px;
      }

      .features-grid {
        grid-template-columns: 1fr;
      }
    }

    /* Steam动画效果 */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .game-detail {
      animation: fadeIn 0.8s ease-out forwards;
    }
  </style>
</head>
<body>
<%
  Object obj = request.getAttribute("list");
  ArrayList<HashMap<String,Object>> list = (ArrayList<HashMap<String,Object>>) obj;
  String uname = "";
  if(session.getAttribute("uname") != null) {
    uname = session.getAttribute("uname").toString();
  }

  String gname = "";
  String gtype = "";
  String gpic = "";
  double gprice = 0.0;
  String gameId = "";

  for(HashMap<String,Object> map : list) {
    gameId = map.get("id").toString();
    gname = map.get("gname").toString();
    gtype = map.get("gtype").toString();
    BigDecimal priceBigDecimal = (BigDecimal) map.get("gprice");
    gprice = priceBigDecimal.doubleValue();
    gpic = map.get("gpic").toString();
  }
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM</div>
  <div class="user-info">
    <span class="user-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="game-container">
  <!-- 游戏详情区域 -->
  <div class="game-detail">
    <!-- 游戏图片区域 -->
    <div class="game-image-section">
      <div class="main-image">
        <img src="img/<%= gpic %>" alt="<%= gname %>">
      </div>

      <!-- 缩略图区域（示例） -->
      <div class="thumbnail-container">
        <div class="thumbnail">
          <img src="img/<%= gpic %>" alt="游戏截图1">
        </div>
        <div class="thumbnail">
          <img src="img/<%= gpic %>" alt="游戏截图2">
        </div>
        <div class="thumbnail">
          <img src="img/<%= gpic %>" alt="游戏截图3">
        </div>
      </div>
    </div>

    <!-- 游戏信息区域 -->
    <div class="game-info-section">
      <h1 class="game-title"><%= gname %></h1>

      <div class="game-meta">
        <div class="game-type"><%= gtype %></div>
      </div>

      <div class="game-price">¥ <%= String.format("%.2f", gprice) %></div>

      <div class="game-description">
        <p>《<%= gname %>》是一款令人惊叹的<%= gtype %>游戏，将带给您前所未有的游戏体验。</p>
        <p>在这个广阔的游戏世界中，您将扮演关键角色，探索神秘领域，解决复杂谜题，并与强大的敌人战斗。</p>
        <p>游戏特色包括：</p>
        <ul>
          <li>沉浸式的开放世界环境</li>
          <li>引人入胜的故事情节</li>
          <li>精美的视觉效果和音效</li>
          <li>深度的角色定制系统</li>
        </ul>
      </div>

      <div class="game-actions">
        <a href="cartC?id=<%=gameId%>&gname=<%=gname%>&gtype=<%=gtype%>&gprice=<%=gprice%>&gpic=<%=gpic%>"
           class="action-btn cart-btn">
          <span class="cart-icon">🛒</span> 加入购物车
        </a>
        <a href="showCC" class="action-btn back-btn">
          <span class="back-icon">↩</span> 返回游戏库
        </a>
      </div>
    </div>
  </div>

  <!-- 游戏特色区域 -->
  <div class="game-features">
    <h2 class="section-title">游戏特色</h2>

    <div class="features-grid">
      <div class="feature-card">
        <div class="feature-icon">🌟</div>
        <h3 class="feature-title">沉浸式体验</h3>
        <p class="feature-desc">精心设计的游戏世界，让您完全沉浸在<%= gname %>的奇幻冒险中。</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">🎮</div>
        <h3 class="feature-title">创新玩法</h3>
        <p class="feature-desc">独特的游戏机制和创新的控制系统，带来前所未有的游戏体验。</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">🎨</div>
        <h3 class="feature-title">视觉盛宴</h3>
        <p class="feature-desc">采用最新图形技术，呈现令人惊叹的视觉效果和细节。</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">🎧</div>
        <h3 class="feature-title">震撼音效</h3>
        <p class="feature-desc">由获奖作曲家创作的原声音乐和专业的音效设计。</p>
      </div>
    </div>
  </div>

  <div class="bottom-nav">
    <a href="user_main.jsp" class="nav-link">返回用户主页</a>
    <a href="index.html" class="nav-link">退出登录</a>
  </div>
</div>

<script>
  // 缩略图点击切换主图功能
  document.querySelectorAll('.thumbnail').forEach(thumb => {
    thumb.addEventListener('click', function() {
      const imgSrc = this.querySelector('img').src;
      document.querySelector('.main-image img').src = imgSrc;

      // 添加动画效果
      const mainImg = document.querySelector('.main-image img');
      mainImg.style.opacity = 0;
      setTimeout(() => {
        mainImg.style.opacity = 1;
        mainImg.style.transition = 'opacity 0.5s ease';
      }, 100);
    });
  });

  // 加入购物车按钮动画
  document.querySelector('.cart-btn').addEventListener('click', function(e) {
    this.style.transform = 'scale(1.05)';
    setTimeout(() => {
      this.style.transform = '';
    }, 300);
  });
</script>
</body>
</html>