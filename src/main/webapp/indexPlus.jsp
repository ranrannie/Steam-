<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Steam</title>
    <style>
        /* Steam风格全局样式 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Motiva Sans', Arial, sans-serif;
        }

        body {
            background: linear-gradient(180deg, #1b2838 0%, #171a25 100%);
            color: #e9e9e9;
            min-height: 100vh;
            position: relative;
        }

        /* Steam顶部导航栏 */
        .steam-header {
            background: linear-gradient(90deg, #171a25 0%, #1b2838 100%);
            height: 104px;
            padding: 0 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #2d445d;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
        }

        .steam-logo {
            font-size: 2.2rem;
            font-weight: 800;
            color: #c6d4df;
            letter-spacing: 1px;
            text-shadow: 0 0 10px rgba(128, 184, 240, 0.5);
            background: linear-gradient(90deg, #67c1f5 0%, #b9e0f5 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            padding-left: 20px;
        }

        /* 右上角登录注册区域 */
        .auth-links {
            display: flex;
            gap: 15px;
            align-items: center;
            padding-right: 30px;
        }

        .steam-btn {
            padding: 10px 20px;
            border-radius: 2px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.2s ease;
            display: inline-block;
            text-align: center;
        }

        .login-btn {
            background: rgba(103, 193, 245, 0.2);
            color: #67c1f5;
            border: 1px solid #67c1f5;
        }

        .login-btn:hover {
            background: rgba(103, 193, 245, 0.4);
            box-shadow: 0 0 15px rgba(103, 193, 245, 0.3);
        }

        .register-btn {
            background: linear-gradient(90deg, #47b0e0 0%, #1e90ff 100%);
            color: #fff;
            border: 1px solid #2d6da3;
        }

        .register-btn:hover {
            background: linear-gradient(90deg, #3ca0d0 0%, #187bcd 100%);
            box-shadow: 0 0 15px rgba(30, 144, 255, 0.4);
        }

        /* 主内容区域 */
        .main-content {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 20px;
            text-align: center;
        }

        .feature-title {
            font-size: 2.8rem;
            color: #67c1f5;
            margin-bottom: 30px;
            font-weight: 300;
            text-shadow: 0 0 10px rgba(103, 193, 245, 0.3);
        }

        .feature-title span {
            font-weight: 600;
            color: #fff;
        }

        .subtitle {
            font-size: 1.3rem;
            color: #c6d4df;
            max-width: 700px;
            margin: 0 auto 50px;
            line-height: 1.6;
        }

        /* Steam特色卡片 */
        .features {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 60px;
            flex-wrap: wrap;
        }

        .feature-card {
            background: rgba(42, 71, 94, 0.5);
            border-radius: 4px;
            padding: 30px;
            width: 280px;
            border: 1px solid #2d445d;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.4);
            background: rgba(42, 71, 94, 0.7);
            border-color: #67c1f5;
        }

        .feature-icon {
            font-size: 3rem;
            color: #67c1f5;
            margin-bottom: 20px;
        }

        .feature-heading {
            font-size: 1.5rem;
            color: #fff;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .feature-desc {
            color: #b8b6b4;
            line-height: 1.6;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .steam-header {
                flex-direction: column;
                height: auto;
                padding: 15px;
            }

            .steam-logo {
                padding: 15px 0;
            }

            .auth-links {
                padding: 15px 0;
            }

            .feature-card {
                width: 100%;
                max-width: 350px;
            }
        }
    </style>
</head>
<body>

<!-- Steam风格顶部导航栏 -->
<header class="steam-header">
    <div class="steam-logo">STEAM</div>
    <div class="auth-links">
        <a href="Login.jsp" class="steam-btn login-btn">登录</a>
        <a href="Register.jsp" class="steam-btn register-btn">加入Steam</a>
    </div>
</header>

<div class="main-content">
    <h1 class="feature-title">探索数千款<span>精彩游戏</span></h1>
    <p class="subtitle">加入拥有数千万玩家的全球社区，浏览不断扩充的游戏库，享受独家优惠、自动游戏更新及其他优质服务</p>

    <div class="features">
        <div class="feature-card">
            <div class="feature-icon">🎮</div>
            <h3 class="feature-heading">海量游戏库</h3>
            <p class="feature-desc">从独立游戏到AAA级大作，享受独家优惠、自动更新及更多功能</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">👥</div>
            <h3 class="feature-heading">活跃社区</h3>
            <p class="feature-desc">加入组群、参加竞赛、在游戏中聊天，并与志趣相投的玩家交流</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">🎁</div>
            <h3 class="feature-heading">独家优惠</h3>
            <p class="feature-desc">享受专属折扣、自动游戏更新及其他优质会员服务</p>
        </div>
    </div>
</div>
</body>
</html>