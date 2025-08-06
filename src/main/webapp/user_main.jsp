<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam 用户主页</title>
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
            --steam-card-hover: rgba(26, 49, 65, 0.85);
            --steam-green: #5dba48;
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
            font-size: 16px;
            display: flex;
            align-items: center;
        }

        .user-icon {
            margin-right: 8px;
            font-size: 18px;
        }

        /* 主容器 */
        .main-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 30px;
        }

        /* 欢迎区域 */
        .welcome-section {
            text-align: center;
            margin: 40px 0 50px;
        }

        .welcome-title {
            font-size: 36px;
            font-weight: 300;
            color: var(--steam-accent);
            margin-bottom: 15px;
        }

        .welcome-subtitle {
            font-size: 18px;
            color: var(--steam-text);
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.5;
        }

        /* 功能卡片区域 */
        .nav-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }

        .nav-card {
            background: var(--steam-card);
            border-radius: 4px;
            padding: 30px;
            text-align: center;
            border: 1px solid var(--steam-border);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            backdrop-filter: blur(3px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .nav-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--steam-blue), var(--steam-green));
        }

        .nav-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
            background: var(--steam-card-hover);
            border-color: var(--steam-blue);
        }

        .nav-icon {
            font-size: 48px;
            margin-bottom: 20px;
            color: var(--steam-blue);
        }

        .nav-link {
            display: block;
            font-size: 20px;
            font-weight: 600;
            color: var(--steam-text-light);
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .nav-card:hover .nav-link {
            color: var(--steam-blue);
        }

        .nav-desc {
            font-size: 14px;
            color: #8ca0b3;
            margin-top: 10px;
            opacity: 0.9;
            max-width: 250px;
        }

        .store-card .nav-icon {
            color: #47b0e0;
        }

        .cart-card .nav-icon {
            color: #ffa500;
        }

        .wallet-card .nav-icon {
            color: #9b59b6;
        }

        .logout-card {
            background: rgba(73, 32, 38, 0.7);
        }

        .logout-card::before {
            background: linear-gradient(90deg, #e74c3c, #ff6b5c);
        }

        .logout-card .nav-icon {
            color: #ff6b5c;
        }

        .logout-card:hover {
            background: rgba(73, 32, 38, 0.85);
        }

        /* 游戏推荐模块 */
        .recommend-section {
            margin-top: 60px;
            padding-top: 30px;
            border-top: 1px solid var(--steam-border);
        }

        .section-title {
            font-size: 24px;
            font-weight: 500;
            color: var(--steam-text-light);
            margin-bottom: 25px;
            position: relative;
            padding-bottom: 10px;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 150px;
            height: 2px;
            background: linear-gradient(90deg, var(--steam-blue), transparent);
        }

        .games-carousel {
            display: flex;
            gap: 20px;
            overflow-x: auto;
            padding-bottom: 20px;
            scrollbar-width: thin;
            scrollbar-color: var(--steam-blue) transparent;
        }

        .game-card {
            min-width: 220px;
            background: var(--steam-card);
            border-radius: 4px;
            overflow: hidden;
            border: 1px solid var(--steam-border);
            transition: all 0.3s ease;
        }

        .game-card:hover {
            transform: translateY(-5px);
            border-color: var(--steam-blue);
            box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
        }

        .game-image {
            height: 120px;
            width: 100%;
            background: linear-gradient(135deg, #1b2838, #2a475e);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--steam-accent);
            font-size: 24px;
        }

        .game-info {
            padding: 15px;
        }

        .game-name {
            font-weight: 600;
            color: var(--steam-text-light);
            margin-bottom: 5px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .game-price {
            color: var(--steam-green);
            font-weight: 600;
        }

        /* 响应式设计 */
        @media (max-width: 992px) {
            .nav-container {
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
            }

            .steam-header {
                padding: 0 20px;
            }
        }

        @media (max-width: 768px) {
            .main-container {
                padding: 0 20px;
            }

            .steam-header {
                flex-wrap: wrap;
                height: auto;
                padding: 15px 20px;
            }

            .user-info {
                margin-top: 15px;
            }

            .welcome-section {
                margin: 20px 0 30px;
            }

            .welcome-title {
                font-size: 28px;
            }

            .nav-card {
                padding: 25px 20px;
            }

            .nav-icon {
                font-size: 40px;
            }

            .recommend-section {
                margin-top: 40px;
            }
        }

        @media (max-width: 480px) {
            .nav-container {
                grid-template-columns: 1fr;
            }

            .welcome-title {
                font-size: 24px;
            }

            .welcome-subtitle {
                font-size: 16px;
            }
        }

        /* Steam动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .nav-card {
            animation: fadeIn 0.5s ease-out forwards;
        }

        .nav-card:nth-child(1) { animation-delay: 0.1s; }
        .nav-card:nth-child(2) { animation-delay: 0.2s; }
        .nav-card:nth-child(3) { animation-delay: 0.3s; }
        .nav-card:nth-child(4) { animation-delay: 0.4s; }
        .nav-card:nth-child(5) { animation-delay: 0.5s; }
        .nav-card:nth-child(6) { animation-delay: 0.6s; }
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

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
    <div class="user-info">
        <span class="user-icon">👤</span> <%= uname %>
    </div>
</div>

<div class="main-container">
    <!-- 欢迎区域 -->
    <div class="welcome-section">
        <h1 class="welcome-title">欢迎回到 Steam, <%= uname %></h1>
        <p class="welcome-subtitle">探索精选游戏、管理您的收藏，参与社区活动并获得专属优惠</p>
    </div>

    <!-- 功能卡片区域 -->
    <div class="nav-container">
        <!-- 游戏库 -->
        <div class="nav-card store-card">
            <div class="nav-icon">🛍️</div>
            <a href="showCC" class="nav-link">游戏中心</a>
            <p class="nav-desc">查看所有游戏，并挑选喜爱的购买</p>
        </div>

        <!-- 购物车 -->
        <div class="nav-card cart-card">
            <div class="nav-icon">🛒</div>
            <a href="cartShow" class="nav-link">购物车</a>
            <p class="nav-desc">查看待购物品，完成交易获取新游戏</p>
        </div>

        <!-- 库 -->
        <div class="nav-card store-card">
            <div class="nav-icon">📦</div>
            <a href="gameBox" class="nav-link">游戏库</a>
            <p class="nav-desc">查看您已拥有的游戏</p>
        </div>

        <!-- 我的订单 -->
        <div class="nav-card">
            <div class="nav-icon">📦</div>
            <a href="orderC?uname=<%=uname%>" class="nav-link">我的订单</a>
            <p class="nav-desc">查看购买历史记录和交易详情</p>
        </div>

        <!-- 修改个人信息 -->
        <div class="nav-card">
            <div class="nav-icon">👤</div>
            <a href="editProfile.jsp" class="nav-link">账户设置</a>
            <p class="nav-desc">修改个人信息、账户偏好和隐私设置</p>
        </div>

        <!-- 余额查询 -->
        <div class="nav-card wallet-card">
            <div class="nav-icon">💰</div>
            <a href="money?uname=<%=uname%>" class="nav-link">钱包余额</a>
            <p class="nav-desc">查看和管理您的 Steam 钱包余额</p>
        </div>

        <!-- 退出登录 -->
        <div class="nav-card logout-card">
            <div class="nav-icon">🚪</div>
            <a href="index.html" class="nav-link">退出登录</a>
            <p class="nav-desc">安全退出您的 Steam 账户</p>
        </div>
    </div>
</div>

<script>
    // 简单的滚动效果
    document.addEventListener('DOMContentLoaded', function() {
        const carousel = document.querySelector('.games-carousel');

        // 在真实项目中，这里会有从服务器获取游戏数据的逻辑
        // 以下是模拟的游戏数据
        const mockGames = [
            { name: "刺客信条：英灵殿", price: "¥ 298", icon: "🗡️" },
            { name: "文明 VI", price: "¥ 199", icon: "🌍" },
            { name: "荒野大镖客2", price: "¥ 249", icon: "🐎" },
            { name: "极限竞速：地平线5", price: "¥ 248", icon: "🏎️" }
        ];

        // 添加模拟游戏（实际项目中应使用真实数据）
        mockGames.forEach(game => {
            const gameCard = document.createElement('div');
            gameCard.className = 'game-card';
            gameCard.innerHTML = `
        <div class="game-image">${game.icon}</div>
        <div class="game-info">
          <div class="game-name">${game.name}</div>
          <div class="game-price">${game.price}</div>
        </div>
      `;
            carousel.appendChild(gameCard);
        });
    });
</script>
</body>
</html>