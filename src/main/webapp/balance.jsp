<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam 钱包余额</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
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
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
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
        .wallet-container {
            background: var(--steam-card);
            border-radius: 8px;
            padding: 40px;
            border: 1px solid var(--steam-border);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
            max-width: 600px;
            width: 100%;
            text-align: center;
            position: relative;
            overflow: hidden;
            backdrop-filter: blur(5px);
            margin-top: 100px;
        }

        .wallet-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--steam-blue), var(--steam-green));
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
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 2px;
            background: linear-gradient(90deg, var(--steam-blue), transparent);
            border-radius: 1px;
        }

        /* 余额显示 */
        .balance-display {
            margin: 40px 0;
            padding: 30px;
            background: rgba(10, 25, 40, 0.3);
            border-radius: 8px;
            border: 1px solid var(--steam-border);
            position: relative;
            overflow: hidden;
        }

        .balance-label {
            font-size: 20px;
            color: var(--steam-text);
            margin-bottom: 15px;
        }

        .balance-amount {
            font-size: 56px;
            font-weight: 700;
            color: var(--steam-gold);
            text-shadow: 0 0 15px rgba(255, 215, 0, 0.4);
            margin: 20px 0;
            position: relative;
            display: inline-block;
        }

        .balance-amount::before {
            content: '¥';
            font-size: 36px;
            margin-right: 10px;
            color: var(--steam-gold);
            opacity: 0.8;
        }

        .currency-symbol {
            font-size: 28px;
            color: var(--steam-text);
            margin-right: 5px;
            vertical-align: super;
        }

        /* 操作按钮 */
        .wallet-actions {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
            flex-wrap: wrap;
        }

        .wallet-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 14px 30px;
            border-radius: 2px;
            font-weight: 600;
            font-size: 16px;
            text-decoration: none;
            transition: all 0.3s ease;
            min-width: 180px;
            border: 1px solid transparent;
        }

        .wallet-btn i {
            margin-right: 10px;
            font-size: 20px;
        }

        .back-btn {
            background: rgba(38, 81, 130, 0.7);
            color: #b3d9ff;
        }

        .back-btn:hover {
            background: rgba(58, 110, 170, 0.7);
            color: white;
            border-color: var(--steam-blue);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(26, 159, 255, 0.3);
        }

        .recharge-btn {
            background: linear-gradient(90deg, var(--steam-green), #4aa336);
            color: white;
        }

        .recharge-btn:hover {
            background: linear-gradient(90deg, #4aa336, #3d8c2d);
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(93, 186, 72, 0.3);
        }

        /* Steam钱包卡片 */
        .wallet-card {
            position: absolute;
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background: radial-gradient(circle, rgba(255,215,0,0.1) 0%, rgba(255,215,0,0) 70%);
            border-radius: 50%;
            opacity: 0.3;
            z-index: -1;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .steam-header {
                padding: 0 20px;
                height: 70px;
            }

            .wallet-container {
                padding: 30px 20px;
                margin-top: 80px;
            }

            .page-title {
                font-size: 28px;
            }

            .balance-amount {
                font-size: 46px;
            }

            .wallet-actions {
                flex-direction: column;
                align-items: center;
                gap: 15px;
            }

            .wallet-btn {
                width: 100%;
                max-width: 300px;
            }
        }

        @media (max-width: 480px) {
            .balance-amount {
                font-size: 36px;
            }

            .page-title {
                font-size: 24px;
            }
        }

        /* Steam动画效果 */
        @keyframes pulse {
            0% { transform: scale(1); opacity: 0.3; }
            50% { transform: scale(1.05); opacity: 0.5; }
            100% { transform: scale(1); opacity: 0.3; }
        }

        .wallet-card {
            animation: pulse 4s ease-in-out infinite;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .wallet-container {
            animation: fadeIn 0.8s ease-out forwards;
        }
    </style>
</head>
<body>
<%
    Object obj = request.getAttribute("list");
    ArrayList<HashMap<String,Object>> list = (ArrayList<HashMap<String,Object>>) obj;
    Double money = 0.0;
    for(HashMap<String,Object> map:list){
        System.out.println(map.get("money"));
        BigDecimal moneyBigDecimal = (BigDecimal) map.get("money");
        money = moneyBigDecimal.doubleValue(); // 正确转换
    }
    // 获取当前用户
    String uname = "";
    if(session.getAttribute("uname") != null) {
        uname = session.getAttribute("uname").toString();
    }
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
    <div class="user-info">
        <span class="user-icon">👤</span> <%= uname %>
    </div>
</div>

<div class="wallet-container">
    <!-- Steam钱包卡片效果 -->
    <div class="wallet-card"></div>

    <h1 class="page-title">Steam 钱包余额</h1>

    <div class="balance-display">
        <div class="balance-label">您的当前余额</div>
        <div class="balance-amount"><%= String.format("%.2f", money) %></div>
        <div class="balance-note">此余额可用于购买 Steam 商店中的所有游戏和软件</div>
    </div>

    <div class="wallet-actions">
        <a href="user_main.jsp" class="wallet-btn back-btn">
            <i>🏠</i> 返回首页
        </a>
        <a href="user_chongqian.jsp?money=<%=money%>" class="wallet-btn recharge-btn">
            <i>💰</i> 余额充值
        </a>
    </div>
</div>
</body>
</html>