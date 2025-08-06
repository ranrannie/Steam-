<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Steam 添加新游戏</title>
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

    .admin-info {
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

    .admin-icon {
      margin-right: 8px;
      font-size: 18px;
    }

    /* 主容器 */
    .admin-container {
      max-width: 800px;
      margin: 40px auto;
      padding: 0 30px;
      flex-grow: 1;
      display: flex;
      flex-direction: column;
    }

    /* 页面标题 */
    .page-title {
      font-size: 28px;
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

    /* Steam风格表单 */
    .steam-form {
      background: var(--steam-card);
      border-radius: 4px;
      padding: 35px;
      border: 1px solid var(--steam-border);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(3px);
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
      padding: 12px 15px;
      background: rgba(10, 25, 40, 0.6);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      color: var(--steam-text-light);
      font-size: 15px;
      transition: all 0.3s ease;
    }

    .form-input:focus {
      outline: none;
      border-color: var(--steam-blue);
      box-shadow: 0 0 10px rgba(26, 159, 255, 0.3);
      background: rgba(10, 25, 40, 0.8);
    }

    .form-input::placeholder {
      color: #6d8da6;
    }

    .file-input-container {
      position: relative;
      overflow: hidden;
      display: inline-block;
      width: 100%;
    }

    .file-input-label {
      display: block;
      padding: 12px 15px;
      background: rgba(10, 25, 40, 0.6);
      border: 1px solid var(--steam-border);
      border-radius: 2px;
      color: var(--steam-text);
      cursor: pointer;
      transition: all 0.3s ease;
      text-align: center;
    }

    .file-input-label:hover {
      background: rgba(10, 25, 40, 0.8);
      border-color: var(--steam-blue);
    }

    .file-input {
      position: absolute;
      left: 0;
      top: 0;
      opacity: 0;
      width: 100%;
      height: 100%;
      cursor: pointer;
    }

    .submit-btn {
      display: block;
      width: 100%;
      padding: 14px;
      background: linear-gradient(90deg, var(--steam-blue), #47b0e0);
      border: none;
      border-radius: 2px;
      color: white;
      font-weight: 600;
      font-size: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      margin-top: 20px;
    }

    .submit-btn:hover {
      background: linear-gradient(90deg, #3ca0d0, #3a8bc0);
      box-shadow: 0 0 15px rgba(26, 159, 255, 0.4);
      transform: translateY(-2px);
    }

    /* 预览区域 */
    .preview-section {
      margin-top: 30px;
      padding: 20px;
      background: rgba(10, 25, 40, 0.3);
      border-radius: 4px;
      border: 1px dashed var(--steam-border);
      display: none;
    }

    .preview-title {
      font-size: 18px;
      color: var(--steam-accent);
      margin-bottom: 15px;
    }

    .preview-container {
      display: flex;
      gap: 20px;
      flex-wrap: wrap;
    }

    .preview-box {
      width: 150px;
      height: 150px;
      background: rgba(0, 0, 0, 0.2);
      border-radius: 4px;
      overflow: hidden;
      position: relative;
    }

    .preview-image {
      width: 100%;
      height: 100%;
      object-fit: cover;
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
    @media (max-width: 768px) {
      .steam-header {
        padding: 0 20px;
        flex-wrap: wrap;
        height: auto;
        padding: 15px 20px;
      }

      .admin-container {
        padding: 0 20px;
      }

      .steam-form {
        padding: 25px;
      }

      .page-title {
        font-size: 24px;
      }

      .bottom-nav {
        flex-direction: column;
        align-items: center;
        gap: 15px;
      }
    }


    /* 下拉选择框样式 */
    .type-select-container {
      position: relative;
    }

    .type-select {
      appearance: none;
      -webkit-appearance: none;
      -moz-appearance: none;
      background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="%236d8da6" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"></polyline></svg>');
      background-repeat: no-repeat;
      background-position: right 15px center;
      background-size: 16px;
      padding-right: 40px;
      cursor: pointer;
    }

    .custom-type-input {
      margin-top: 10px;
      transition: all 0.3s ease;
    }

    /* 下拉箭头样式 */
    .type-select-container::after {
      content: '';
      position: absolute;
      top: 50%;
      right: 15px;
      transform: translateY(-50%);
      width: 0;
      height: 0;
      border-left: 5px solid transparent;
      border-right: 5px solid transparent;
      border-top: 5px solid #6d8da6;
      pointer-events: none;
    }
  </style>
</head>
<body>
<%
  String uname = session.getAttribute("uname").toString();
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
  <div class="steam-logo">STEAM ADMIN</div>
  <div class="admin-info">
    <span class="admin-icon">👤</span> <%= uname %>
  </div>
</div>

<div class="admin-container">
  <h1 class="page-title">添加新游戏</h1>

  <form action="tianjiaC" method="post" enctype="multipart/form-data" class="steam-form" id="gameForm">
    <div class="form-group">
      <label class="form-label">游戏名称</label>
      <input type="text" name="gname" class="form-input" placeholder="输入游戏名称（最多50字符）" required>
    </div>

    <div class="form-group">
      <label class="form-label">游戏价格（¥）</label>
      <input type="number" name="gprice" class="form-input" placeholder="输入游戏价格（如：199）" min="0" step="0.01" required>
    </div>

    <div class="form-group">
      <label class="form-label">游戏类型</label>
      <div class="type-select-container">
        <select name="gtype" class="form-input type-select" id="gameTypeSelect" required>
          <option value="" disabled selected>请选择游戏类型</option>
          <option value="动作">动作</option>
          <option value="冒险">冒险</option>
          <option value="角色扮演">角色扮演</option>
          <option value="策略">策略</option>
          <option value="模拟">模拟</option>
          <option value="体育">体育</option>
          <option value="竞速">竞速</option>
          <option value="格斗">格斗</option>
          <option value="射击">射击</option>
          <option value="恐怖">恐怖</option>
          <option value="沙盒">沙盒</option>
          <option value="益智">益智</option>
          <option value="音乐">音乐</option>
          <option value="其他">其他（请在下框中输入）</option>
        </select>
      </div>
      <input type="text" name="custom_gtype" class="form-input custom-type-input" id="customTypeInput" placeholder="输入自定义游戏类型" style="display: none;">
    </div>

    <div class="form-group">
      <label class="form-label">游戏封面图片</label>
      <div class="file-input-container">
        <label class="file-input-label" id="fileLabel">
          <span id="fileName">点击选择图片文件（推荐尺寸：600x900）</span>
        </label>
        <input type="file" name="gpic" class="file-input" id="fileInput" accept="image/*">
      </div>
    </div>

    <div class="preview-section" id="previewSection">
      <h3 class="preview-title">图片预览</h3>
      <div class="preview-container">
        <div class="preview-box">
          <img id="previewImage" class="preview-image" src="" alt="游戏封面预览">
        </div>
      </div>
    </div>
    <button type="submit" class="submit-btn">添加游戏到Steam库</button>
  </form>

  <div class="bottom-nav">
    <a href="root_main.jsp" class="nav-link">返回管理员面板</a>
    <a href="showC" class="nav-link">查看游戏库</a>
  </div>
</div>

<script>
  // 文件选择预览功能
  document.getElementById('fileInput').addEventListener('change', function(e) {
    const file = e.target.files[0];
    if (file) {
      // 更新文件名显示
      document.getElementById('fileName').textContent = file.name;

      // 显示预览区域
      const previewSection = document.getElementById('previewSection');
      previewSection.style.display = 'block';

      // 创建预览
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('previewImage').src = e.target.result;
      }
      reader.readAsDataURL(file);
    }
  });

  // 表单提交前验证
  document.getElementById('gameForm').addEventListener('submit', function(e) {
    const fileInput = document.getElementById('fileInput');
    if (!fileInput.files.length) {
      alert('请选择游戏封面图片');
      e.preventDefault();
      return false;
    }

    const price = document.querySelector('input[name="gprice"]').value;
    if (parseFloat(price) <= 0) {
      alert('游戏价格必须大于0');
      e.preventDefault();
      return false;
    }

    return true;
  });



  // 当选择"其他"时显示自定义输入框
  document.getElementById('gameTypeSelect').addEventListener('change', function() {
    const customInput = document.getElementById('customTypeInput');
    if (this.value === '其他') {
      customInput.style.display = 'block';
      customInput.setAttribute('required', 'required');
    } else {
      customInput.style.display = 'none';
      customInput.removeAttribute('required');
    }
  });

  // 表单提交时处理自定义类型
  document.querySelector('form').addEventListener('submit', function(e) {
    const typeSelect = document.getElementById('gameTypeSelect');
    const customInput = document.getElementById('customTypeInput');

    if (typeSelect.value === '其他') {
      if (customInput.value.trim() === '') {
        e.preventDefault();
        alert('请输入自定义游戏类型');
        customInput.focus();
        return false;
      }
      // 将自定义类型值赋给隐藏字段
      typeSelect.value = customInput.value.trim();
    }
    return true;
  });
</script>
</body>
</html>