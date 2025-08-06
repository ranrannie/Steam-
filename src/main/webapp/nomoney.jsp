<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam - 余额不足</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Steam顶部导航栏 */
        .steam-header {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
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

        /* 错误提示容器 */
        .error-container {
            background: var(--steam-card);
            border-radius: 4px;
            padding: 40px;
            border: 1px solid var(--steam-border);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(5px);
            width: 500px;
            max-width: 90%;
            text-align: center;
            animation: fadeIn 0.8s ease-out;
        }

        .error-icon {
            font-size: 80px;
            color: var(--steam-red);
            margin-bottom: 20px;
            text-shadow: 0 0 15px rgba(231, 76, 60, 0.4);
        }

        .error-title {
            font-size: 32px;
            color: var(--steam-text-light);
            margin-bottom: 15px;
        }

        .error-message {
            font-size: 18px;
            color: var(--steam-text);
            margin-bottom: 30px;
            line-height: 1.5;
        }

        .btn-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            padding: 14px 30px;
            border-radius: 2px;
            color: white;
            font-weight: 600;
            font-size: 16px;
            text-decoration: none;
            transition: all 0.3s ease;
            min-width: 180px;
            text-align: center;
        }

        .recharge-btn {
            background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
        }

        .recharge-btn:hover {
            background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
            box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
            transform: translateY(-2px);
        }

        .back-btn {
            background: linear-gradient(90deg, var(--steam-green), #4aa336);
        }

        .back-btn:hover {
            background: linear-gradient(90deg, #4aa336, #3d8c2d);
            box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
            transform: translateY(-2px);
        }

        /* Steam动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .steam-header {
                padding: 0 20px;
                flex-wrap: wrap;
                height: auto;
                padding: 15px 20px;
            }

            .error-container {
                padding: 30px;
            }

            .error-title {
                font-size: 28px;
            }

            .btn-container {
                flex-direction: column;
                align-items: center;
                gap: 15px;
            }

            .btn {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .error-container {
                padding: 25px 20px;
            }

            .error-title {
                font-size: 24px;
            }

            .error-icon {
                font-size: 60px;
            }
        }
    </style>
</head>
<body>
<%
    String uname = session.getAttribute("uname").toString();
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
</div>

<div class="error-container">
    <div class="error-icon">⚠️</div>
    <h1 class="error-title">余额不足</h1>
    <p class="error-message">
        您的账户余额不足以完成本次购买<br>
        请充值后重试
    </p>

    <div class="btn-container">
        <a href="money?uname=<%=uname%>" class="btn recharge-btn">前往充值</a>
        <a href="user_main.jsp" class="btn back-btn">返回用户主页</a>
    </div>
</div>
</body>
</html>