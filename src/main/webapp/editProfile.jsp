<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 个人中心</title>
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
      flex-direction: column;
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
    .profile-container {
      max-width: 800px;
      margin: 40px auto;
      padding: 0 30px;
      flex-grow: 1;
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
      left: 0;
      width: 200px;
      height: 2px;
      background: linear-gradient(90deg, var(--steam-blue), transparent);
      border-radius: 1px;
    }

    /* 个人资料卡片 */
    .profile-card {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 35px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
      margin-bottom: 40px;
    }

    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 30px;
      padding-bottom: 20px;
      border-bottom: 1px solid rgba(128, 184, 240, 0.2);
    }

    .avatar-container {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      overflow: hidden;
      margin-right: 25px;
      border: 3px solid var(--steam-blue);
      box-shadow: 0 0 20px rgba(26, 159, 255, 0.4);
    }

    .avatar {
      width: 100%;
      height: 100%;
      object-fit: cover;
      background: linear-gradient(135deg, #1b2838, #2a475e);
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--steam-accent);
      font-size: 48px;
    }

    .user-details {
      flex-grow: 1;
    }

    .username {
      font-size: 28px;
      font-weight: 600;
      color: var(--steam-text-light);
      margin-bottom: 10px;
    }

    .member-since {
      color: #8ca0b3;
      font-size: 16px;
    }

    /* 密码修改表单 */
    .password-form {
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      padding: 30px;
      border: 1px solid var(--steam-border);
    }

    .form-title {
      font-size: 22px;
      color: var(--steam-text-light);
      margin-bottom: 25px;
      padding-bottom: 15px;
      border-bottom: 1px solid rgba(128, 184, 240, 0.2);
    }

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

    .password-strength {
      height: 5px;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 2px;
      margin-top: 8px;
      overflow: hidden;
      position: relative;
    }

    .strength-meter {
      height: 100%;
      width: 0;
      background: var(--steam-red);
      transition: all 0.3s ease;
    }

    .strength-text {
      font-size: 14px;
      margin-top: 5px;
      color: #8ca0b3;
    }

    .input-hint {
      font-size: 14px;
      color: #8ca0b3;
      margin-top: 8px;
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

    /* 安全提示 */
    .security-tips {
      background: rgba(110, 38, 46, 0.2);
      border-radius: 4px;
      padding: 20px;
      border: 1px solid rgba(231, 76, 60, 0.3);
      margin-top: 30px;
    }

    .security-title {
      font-size: 18px;
      color: #ff9a9a;
      margin-bottom: 15px;
      display: flex;
      align-items: center;
    }

    .security-icon {
      margin-right: 10px;
      font-size: 20px;
    }

    .security-list {
      padding-left: 20px;
    }

    .security-item {
      margin-bottom: 10px;
      color: #ffb3b3;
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
    @media (max-width: 992px) {
      .profile-header {
        flex-direction: column;
        text-align: center;
      }

      .avatar-container {
        margin-right: 0;
        margin-bottom: 20px;
      }
    }

    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        flex-wrap: wrap;
        height: auto;
        padding: 15px 20px;
      }

      .profile-container {
        padding: 0 20px;
      }

      .page-title {
        font-size: 28px;
      }

      .profile-card {
        padding: 25px;
      }

      .bottom-nav {
        flex-direction: column;
        align-items: center;
        gap: 15px;
      }
    }

    @media (max-width: 480px) {
      .avatar-container {
        width: 100px;
        height: 100px;
      }

      .username {
        font-size: 24px;
      }

      .password-form {
        padding: 20px;
      }
    }

    /* Steam动画效果 */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .profile-card {
      animation: fadeIn 0.6s ease-out forwards;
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
  <div class="user-info">
    <span class="user-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="profile-container">
  <h1 class="page-title">个人中心</h1>

  <div class="profile-card">
    <!-- 用户信息头部 -->
    <div class="profile-header">
      <div class="avatar-container">
        <div class="avatar">👤</div>
      </div>
      <div class="user-details">
        <div class="username"><%= uname %></div>
        <div class="member-since">Steam 会员 · 2023年加入</div>
      </div>
    </div>

    <!-- 密码修改表单 -->
    <div class="password-form">
      <h2 class="form-title">修改密码</h2>

      <form method="post" action="personC" id="passwordForm">
        <div class="form-group">
          <label class="form-label">当前用户名</label>
          <input type="text" id="username" name="uname" class="form-input" value="<%= uname %>" readonly>
        </div>

        <div class="form-group">
          <label class="form-label">新密码</label>
          <input type="password" id="password" name="upswd" class="form-input" placeholder="请输入新密码" required>
          <div class="password-strength">
            <div class="strength-meter" id="strengthMeter"></div>
          </div>
          <div class="strength-text" id="strengthText">密码强度: 弱</div>
          <div class="input-hint">至少8位，包含字母和数字</div>
        </div>

        <div class="form-group">
          <label class="form-label">确认新密码</label>
          <input type="password" id="confirm-password" name="confirm_upswd" class="form-input" placeholder="请再次输入新密码" required>
          <div class="input-hint" id="passwordMatchHint"></div>
        </div>

        <button type="submit" class="submit-btn">更新密码</button>
      </form>

      <!-- 安全提示 -->
      <div class="security-tips">
        <h3 class="security-title">
          <span class="security-icon">🔒</span> 账户安全提示
        </h3>
        <ul class="security-list">
          <li class="security-item">使用强密码，包含大小写字母、数字和特殊符号</li>
          <li class="security-item">不要在多个网站使用相同的密码</li>
          <li class="security-item">定期更新密码以增强安全性</li>
          <li class="security-item">启用 Steam 手机令牌进行双重验证</li>
        </ul>
      </div>
    </div>
  </div>

  <div class="bottom-nav">
    <a href="user_main.jsp" class="nav-link">返回用户主页</a>
    <a href="index.html" class="nav-link">退出登录</a>
  </div>
</div>

<script>
  // 密码强度检测
  const passwordInput = document.getElementById('password');
  const strengthMeter = document.getElementById('strengthMeter');
  const strengthText = document.getElementById('strengthText');
  const confirmPasswordInput = document.getElementById('confirm-password');
  const passwordMatchHint = document.getElementById('passwordMatchHint');

  passwordInput.addEventListener('input', function() {
    const password = this.value;
    let strength = 0;

    // 长度检测
    if (password.length >= 8) strength += 1;
    if (password.length >= 12) strength += 1;

    // 包含小写字母
    if (/[a-z]/.test(password)) strength += 1;

    // 包含大写字母
    if (/[A-Z]/.test(password)) strength += 1;

    // 包含数字
    if (/[0-9]/.test(password)) strength += 1;

    // 包含特殊字符
    if (/[^A-Za-z0-9]/.test(password)) strength += 1;

    // 更新强度指示器
    let strengthPercentage = 0;
    let strengthLabel = '';
    let strengthColor = '';

    if (strength <= 2) {
      strengthPercentage = 33;
      strengthLabel = '弱';
      strengthColor = '#e74c3c';
    } else if (strength <= 4) {
      strengthPercentage = 66;
      strengthLabel = '中等';
      strengthColor = '#f39c12';
    } else {
      strengthPercentage = 100;
      strengthLabel = '强';
      strengthColor = '#2ecc71';
    }

    strengthMeter.style.width = strengthPercentage + '%';
    strengthMeter.style.background = strengthColor;
    strengthText.textContent = '密码强度: ' + strengthLabel;
    strengthText.style.color = strengthColor;
  });

  // 密码匹配检测
  confirmPasswordInput.addEventListener('input', function() {
    const password = passwordInput.value;
    const confirmPassword = this.value;

    if (password && confirmPassword) {
      if (password === confirmPassword) {
        passwordMatchHint.textContent = '密码匹配';
        passwordMatchHint.style.color = '#2ecc71';
      } else {
        passwordMatchHint.textContent = '密码不匹配';
        passwordMatchHint.style.color = '#e74c3c';
      }
    } else {
      passwordMatchHint.textContent = '';
    }
  });

  // 表单提交验证
  document.getElementById('passwordForm').addEventListener('submit', function(e) {
    const password = passwordInput.value;
    const confirmPassword = confirmPasswordInput.value;

    // 密码长度验证
    if (password.length < 8) {
      alert('密码长度至少需要8个字符');
      e.preventDefault();
      return false;
    }

    // 密码复杂度验证
    if (!/[a-z]/.test(password) || !/[A-Z]/.test(password) || !/[0-9]/.test(password)) {
      alert('密码必须包含大小写字母和数字');
      e.preventDefault();
      return false;
    }

    // 密码匹配验证
    if (password !== confirmPassword) {
      alert('两次输入的密码不匹配');
      e.preventDefault();
      return false;
    }

    return true;
  });
</script>
</body>
</html>