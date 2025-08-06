<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 登录</title>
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

    /* 登录容器 */
    .login-container {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 40px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
      backdrop-filter: blur(5px);
      width: 450px;
      max-width: 90%;
      animation: fadeIn 0.8s ease-out;
    }

    .login-title {
      font-size: 32px;
      font-weight: 400;
      color: var(--steam-accent);
      margin-bottom: 30px;
      text-align: center;
      position: relative;
      padding-bottom: 15px;
    }

    .login-title::after {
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

    /* 表单样式 */
    .form-group {
      margin-bottom: 25px;
    }

    .form-label {
      display: block;
      margin-bottom: 10px;
      font-weight: 600;
      color: var(--steam-text-light);
      font-size: 16px;
    }

    .form-input {
      width: 100%;
      padding: 14px 18px;
      background: rgba(10, 25, 40, 0.6);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      color: var(--steam-text-light);
      font-size: 16px;
      transition: all 0.3s ease;
    }

    .form-input:focus {
      outline: none;
      border-color: var(--steam-blue);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.3);
      background: rgba(10, 25, 40, 0.8);
    }

    .form-input::placeholder {
      color: #6d8da6;
    }

    .submit-btn {
      display: block;
      width: 100%;
      padding: 16px;
      background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
      border: none;
      border-radius: 2px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      margin-top: 20px;
    }

    .submit-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
      transform: translateY(-2px);
    }

    /* 额外选项 */
    .login-options {
      display: flex;
      justify-content: space-between;
      margin-top: 15px;
      font-size: 14px;
    }

    .remember-me {
      display: flex;
      align-items: center;
    }

    .remember-checkbox {
      margin-right: 8px;
      accent-color: var(--steam-blue);
    }

    .forgot-password {
      color: var(--steam-blue);
      text-decoration: none;
    }

    .forgot-password:hover {
      text-decoration: underline;
    }

    /* 注册链接 */
    .register-link {
      text-align: center;
      margin-top: 25px;
      padding-top: 20px;
      border-top: 1px solid rgba(128, 184, 240, 0.2);
      font-size: 15px;
    }

    .register-link a {
      color: var(--steam-blue);
      text-decoration: none;
      font-weight: 600;
      margin-left: 5px;
    }

    .register-link a:hover {
      text-decoration: underline;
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

      .login-container {
        padding: 30px;
      }

      .login-title {
        font-size: 28px;
      }
    }

    @media (max-width: 480px) {
      .login-container {
        padding: 25px 20px;
      }

      .login-title {
        font-size: 24px;
      }

      .login-options {
        flex-direction: column;
        gap: 10px;
      }
    }
  </style>
</head>
<body>
<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM</div>
</div>

<div class="login-container">
  <h1 class="login-title">登录 Steam</h1>

  <form action="loginC" method="post">
    <div class="form-group">
      <label class="form-label">用户名</label>
      <input type="text" id="username" name="uname" class="form-input" placeholder="请输入用户名" required>
    </div>

    <div class="form-group">
      <label class="form-label">密码</label>
      <input type="password" id="password" name="upswd" class="form-input" placeholder="请输入密码" required>
    </div>

    <div class="login-options">
      <div class="remember-me">
        <input type="checkbox" id="remember" class="remember-checkbox">
        <label for="remember">记住我</label>
      </div>
      <a href="#" class="forgot-password">忘记密码？</a>
    </div>

    <button type="submit" class="submit-btn">登录</button>
  </form>

  <div class="register-link">
    没有账号？<a href="Register.jsp">立即注册</a>
  </div>
</div>
</body>
</html>