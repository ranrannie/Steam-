<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>注册失败 - Steam</title>
    <style>
        /* Steam风格全局变量 */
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
            --steam-orange: #f39c12;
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

        /* 错误容器 */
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
            margin-bottom: 25px;
            text-shadow: 0 0 20px rgba(231, 76, 60, 0.5);
        }

        .error-title {
            font-size: 32px;
            font-weight: 400;
            color: var(--steam-text-light);
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 15px;
        }

        .error-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 150px;
            height: 2px;
            background: linear-gradient(90deg, var(--steam-red), transparent);
            border-radius: 1px;
        }

        .error-message {
            font-size: 18px;
            margin-bottom: 30px;
            line-height: 1.6;
            color: var(--steam-text-light);
        }

        .error-detail {
            background: rgba(231, 76, 60, 0.1);
            border: 1px solid var(--steam-red);
            border-radius: 4px;
            padding: 15px;
            margin: 25px 0;
            font-size: 16px;
            text-align: left;
        }

        .error-detail p {
            margin-bottom: 10px;
        }

        .error-detail ul {
            padding-left: 20px;
            margin-top: 10px;
        }

        .error-detail li {
            margin-bottom: 8px;
        }

        .back-btn {
            display: inline-block;
            padding: 14px 30px;
            background: linear-gradient(90deg, var(--steam-blue), #3a8fc9);
            border: none;
            border-radius: 2px;
            color: white;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            margin-top: 15px;
        }

        .back-btn:hover {
            background: linear-gradient(90deg, #3a8fc9, #2a7db8);
            box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
            transform: translateY(-2px);
        }

        .steam-support {
            margin-top: 30px;
            font-size: 14px;
            color: var(--steam-accent);
        }

        .steam-support a {
            color: var(--steam-blue);
            text-decoration: none;
        }

        .steam-support a:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        @media (max-width: 768px) {
            .error-container {
                padding: 30px;
            }

            .error-title {
                font-size: 28px;
            }

            .error-icon {
                font-size: 60px;
            }
        }

        @media (max-width: 480px) {
            .error-container {
                padding: 25px 20px;
            }

            .error-title {
                font-size: 24px;
            }

            .error-message {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
</div>

<div class="error-container">
    <div class="error-icon">⚠️</div>
    <h1 class="error-title">注册失败</h1>

    <p class="error-message">
        您输入的用户名已被使用，请尝试其他用户名
    </p>

    <div class="error-detail">
        <p><strong>可能的原因：</strong></p>
        <ul>
            <li>该用户名已被其他用户注册</li>
            <li>您之前可能已经注册过该用户名</li>
            <li>用户名包含无效字符或格式不正确</li>
        </ul>
    </div>

    <a href="Register.jsp" class="back-btn">返回注册页面</a>

    <div class="steam-support">
        需要帮助？<a href="#">联系Steam客服</a>
    </div>
</div>

<script>
    // 添加轻微动画效果
    document.querySelector('.error-icon').style.animation = 'pulse 2s infinite';

    // 添加返回按钮悬停效果
    const backBtn = document.querySelector('.back-btn');
    backBtn.addEventListener('mouseenter', function() {
        this.style.transform = 'translateY(-3px)';
        this.style.boxShadow = '0 5px 15px rgba(26, 159, 255, 0.5)';
    });

    backBtn.addEventListener('mouseleave', function() {
        this.style.transform = 'translateY(0)';
        this.style.boxShadow = 'none';
    });
</script>
</body>
</html>