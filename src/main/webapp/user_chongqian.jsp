<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 钱包充值</title>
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
    .recharge-container {
      max-width: 600px;
      margin: 50px auto;
      padding: 0 30px;
    }

    /* 页面标题 */
    .page-title {
      font-size: 32px;
      font-weight: 400;
      color: var(--steam-accent);
      margin-bottom: 30px;
      padding-bottom: 15px;
      position: relative;
      text-align: center;
    }

    .page-title::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 50%;
      transform: translateX(-50%);
      width: 200px;
      height: 2px;
      background: linear-gradient(90deg, var(--steam-blue), transparent);
      border-radius: 1px;
    }

    /* 充值卡片 */
    .recharge-card {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 40px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
    }

    /* 当前余额 */
    .balance-info {
      text-align: center;
      margin-bottom: 30px;
      padding: 20px;
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      border: 1px dashed var(--steam-border);
    }

    .balance-label {
      font-size: 18px;
      color: var(--steam-text);
      margin-bottom: 10px;
    }

    .balance-amount {
      font-size: 32px;
      font-weight: 700;
      color: var(--steam-gold);
      text-shadow: 0 0 10px rgba(255, 215, 0, 0.3);
    }

    /* 充值表单 */
    .recharge-form {
      display: flex;
      flex-direction: column;
      gap: 25px;
    }

    .form-group {
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .form-label {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
    }

    .amount-input {
      padding: 14px 20px;
      background: rgba(10, 25, 40, 0.6);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      color: var(--steam-text-light);
      font-size: 18px;
      transition: all 0.3s ease;
    }

    .amount-input:focus {
      outline: none;
      border-color: var(--steam-blue);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.3);
      background: rgba(10, 25, 40, 0.8);
    }

    .amount-input::placeholder {
      color: #6d8da6;
    }

    /* 充值金额选项 */
    .amount-options {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
      gap: 15px;
      margin-top: 10px;
    }

    .amount-option {
      padding: 12px;
      background: rgba(10, 25, 40, 0.3);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      text-align: center;
      cursor: pointer;
      transition: all 0.2s ease;
    }

    .amount-option:hover {
      background: rgba(26, 159, 255, 0.2);
      border-color: var(--steam-blue);
    }

    .amount-option.active {
      background: rgba(26, 159, 255, 0.4);
      border-color: var(--steam-blue);
      box-shadow: 0 0 10px rgba(26, 159, 255, 0.3);
    }

    .amount-value {
      font-size: 18px;
      font-weight: 600;
      color: var(--steam-text-light);
    }

    .amount-yuan {
      font-size: 14px;
      color: var(--steam-text);
    }

    /* 支付方式 */
    .payment-methods {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
      gap: 15px;
      margin-top: 10px;
    }

    .payment-method {
      padding: 15px;
      background: rgba(10, 25, 40, 0.3);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      text-align: center;
      cursor: pointer;
      transition: all 0.2s ease;
    }

    .payment-method:hover {
      background: rgba(26, 159, 255, 0.2);
      border-color: var(--steam-blue);
    }

    .payment-method.active {
      background: rgba(26, 159, 255, 0.4);
      border-color: var(--steam-blue);
      box-shadow: 0 0 10px rgba(26, 159, 255, 0.3);
    }

    .payment-icon {
      font-size: 24px;
      margin-bottom: 10px;
      color: var(--steam-accent);
    }

    .payment-name {
      font-size: 14px;
      color: var(--steam-text-light);
    }

    /* 提交按钮 */
    .submit-btn {
      padding: 16px;
      background: linear-gradient(90deg, var(--steam-green), #4aa336);
      border: none;
      border-radius: 2px;
      color: white;
      font-weight: 600;
      font-size: 18px;
      cursor: pointer;
      transition: all 0.3s ease;
      margin-top: 20px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .submit-btn:hover {
      background: linear-gradient(90deg, #4aa336, #3d8c2d);
      box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
      transform: translateY(-3px);
    }

    /* 底部导航 */
    .bottom-nav {
      display: flex;
      justify-content: center;
      margin-top: 40px;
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
    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        flex-wrap: wrap;
        height: auto;
        padding: 15px 20px;
      }

      .recharge-container {
        padding: 0 20px;
      }

      .page-title {
        font-size: 28px;
      }

      .recharge-card {
        padding: 30px;
      }

      .amount-options {
        grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
      }
    }

    @media (max-width: 480px) {
      .page-title {
        font-size: 24px;
      }

      .balance-amount {
        font-size: 28px;
      }

      .amount-options {
        grid-template-columns: repeat(2, 1fr);
      }

      .payment-methods {
        grid-template-columns: 1fr;
      }
    }

    /* Steam动画效果 */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .recharge-card {
      animation: fadeIn 0.8s ease-out forwards;
    }
  </style>
</head>
<body>
<%
  double yue = Double.parseDouble(request.getParameter("money"));
  String uname = session.getAttribute("uname").toString();
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM</div>
  <div class="user-info">
    <span class="user-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="recharge-container">
  <h1 class="page-title">Steam 钱包充值</h1>

  <div class="recharge-card">
    <!-- 当前余额 -->
    <div class="balance-info">
      <div class="balance-label">当前账户余额</div>
      <div class="balance-amount">¥ <%= String.format("%.2f", yue) %></div>
    </div>

    <!-- 充值表单 -->
    <form action="cq" method="post" class="recharge-form">
      <input type="hidden" name="yue" value="<%= yue %>">
      <input type="hidden" name="uname" value="<%= uname %>">

      <div class="form-group">
        <label class="form-label">充值金额</label>
        <input type="number" name="money" class="amount-input" placeholder="输入充值金额" min="1" step="0.01" required>

        <!-- 充值金额选项 -->
        <div class="amount-options">
          <div class="amount-option" data-amount="50">
            <div class="amount-value">50</div>
            <div class="amount-yuan">元</div>
          </div>
          <div class="amount-option" data-amount="100">
            <div class="amount-value">100</div>
            <div class="amount-yuan">元</div>
          </div>
          <div class="amount-option" data-amount="200">
            <div class="amount-value">200</div>
            <div class="amount-yuan">元</div>
          </div>
          <div class="amount-option" data-amount="500">
            <div class="amount-value">500</div>
            <div class="amount-yuan">元</div>
          </div>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">支付方式</label>

        <!-- 支付方式选项 -->
        <div class="payment-methods">
          <div class="payment-method" data-method="alipay">
            <div class="payment-icon">💰</div>
            <div class="payment-name">支付宝</div>
          </div>
          <div class="payment-method" data-method="wechat">
            <div class="payment-icon">💳</div>
            <div class="payment-name">微信支付</div>
          </div>
          <div class="payment-method" data-method="bank">
            <div class="payment-icon">🏦</div>
            <div class="payment-name">银行卡</div>
          </div>
          <div class="payment-method" data-method="steam">
            <div class="payment-icon">🎮</div>
            <div class="payment-name">Steam钱包</div>
          </div>
        </div>
      </div>

      <button type="submit" class="submit-btn">立即充值</button>
    </form>
  </div>

  <div class="bottom-nav">
    <a href="user_main.jsp" class="nav-link">返回首页</a>
  </div>
</div>

<script>
  // 充值金额选项交互
  document.querySelectorAll('.amount-option').forEach(option => {
    option.addEventListener('click', function() {
      // 移除其他选项的active类
      document.querySelectorAll('.amount-option').forEach(opt => {
        opt.classList.remove('active');
      });

      // 添加active类到当前选项
      this.classList.add('active');

      // 设置输入框的值
      const amount = this.getAttribute('data-amount');
      document.querySelector('input[name="money"]').value = amount;
    });
  });

  // 支付方式选项交互
  document.querySelectorAll('.payment-method').forEach(method => {
    method.addEventListener('click', function() {
      // 移除其他选项的active类
      document.querySelectorAll('.payment-method').forEach(mtd => {
        mtd.classList.remove('active');
      });

      // 添加active类到当前选项
      this.classList.add('active');
    });
  });

  // 表单提交前验证
  document.querySelector('.recharge-form').addEventListener('submit', function(e) {
    const amount = document.querySelector('input[name="money"]').value;
    if (!amount || parseFloat(amount) <= 0) {
      e.preventDefault();
      alert('请输入有效的充值金额');
      return false;
    }

    const selectedMethod = document.querySelector('.payment-method.active');
    if (!selectedMethod) {
      e.preventDefault();
      alert('请选择支付方式');
      return false;
    }

    return true;
  });
</script>
</body>
</html>