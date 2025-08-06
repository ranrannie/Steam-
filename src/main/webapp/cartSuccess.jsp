<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 添加成功</title>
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
      align-items: center;
      justify-content: center;
    }

    /* 成功提示容器 */
    .success-container {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 40px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
      max-width: 600px;
      width: 90%;
      text-align: center;
    }

    .success-icon {
      font-size: 80px;
      color: var(--steam-green);
      margin-bottom: 20px;
      text-shadow: 0 0 15px rgba(93, 186, 72, 0.5);
    }

    .success-title {
      font-size: 32px;
      color: var(--steam-text-light);
      margin-bottom: 15px;
    }

    .success-message {
      font-size: 18px;
      color: var(--steam-text);
      margin-bottom: 30px;
      line-height: 1.5;
    }

    .btn-container {
      display: flex;
      justify-content: center;
      gap: 20px;
      flex-wrap: wrap;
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
      min-width: 200px;
      text-align: center;
    }

    .home-btn {
      background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
    }

    .home-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
      transform: translateY(-2px);
    }

    .cart-btn {
      background: linear-gradient(90deg, var(--steam-green), #4aa336);
    }

    .cart-btn:hover {
      background: linear-gradient(90deg, #4aa336, #3d8c2d);
      box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
      transform: translateY(-2px);
    }

    /* 响应式设计 */
    @media (max-width: 768px) {
      .success-container {
        padding: 30px 20px;
      }

      .success-title {
        font-size: 28px;
      }

      .btn-container {
        flex-direction: column;
        gap: 15px;
      }

      .btn {
        width: 100%;
      }
    }
  </style>
</head>
<body>
<%
  String uname = request.getAttribute("uname").toString();
  String id = request.getAttribute("gid").toString();
  session.setAttribute("uname",uname);
  session.setAttribute("gid",id);
%>

<div class="success-container">
  <div class="success-icon">✓</div>
  <h1 class="success-title">添加购物车成功！</h1>
  <p class="success-message">商品已成功添加到您的购物车，现在您可以继续购物或查看购物车</p>

  <div class="btn-container">
    <a href="user_main.jsp" class="btn home-btn">返回首页</a>
    <a href="cartShow" class="btn cart-btn">查看购物车</a>
  </div>
</div>
</body>
</html>