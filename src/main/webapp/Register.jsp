<%@ page import="com.wei.steam_copy.utils.DbUtils" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam 注册</title>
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

        /* 注册容器 */
        .register-container {
            background: var(--steam-card);
            border-radius: 4px;
            padding: 40px;
            border: 1px solid var(--steam-border);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(5px);
            width: 500px;
            max-width: 90%;
            animation: fadeIn 0.8s ease-out;
        }

        .register-title {
            font-size: 32px;
            font-weight: 400;
            color: var(--steam-accent);
            margin-bottom: 30px;
            text-align: center;
            position: relative;
            padding-bottom: 15px;
        }

        .register-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 150px;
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

        .input-hint {
            font-size: 14px;
            color: #8ca0b3;
            margin-top: 8px;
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

        .role-selector {
            display: flex;
            gap: 20px;
            margin-top: 10px;
        }

        .role-option {
            display: flex;
            align-items: center;
        }

        .role-radio {
            margin-right: 8px;
            accent-color: var(--steam-blue);
        }

        .role-label {
            font-weight: 500;
        }

        .submit-btn {
            display: block;
            width: 100%;
            padding: 16px;
            background: linear-gradient(90deg, var(--steam-green), #4aa336);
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
            background: linear-gradient(90deg, #4aa336, #3d8c2d);
            box-shadow: 0 0 15px rgba(93, 186, 72, 0.4);
            transform: translateY(-2px);
        }

        /* 登录链接 */
        .login-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid rgba(128, 184, 240, 0.2);
            font-size: 15px;
        }

        .login-link a {
            color: var(--steam-blue);
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .login-link a:hover {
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

            .register-container {
                padding: 30px;
            }

            .register-title {
                font-size: 28px;
            }

            .role-selector {
                flex-direction: column;
                gap: 10px;
            }
        }

        @media (max-width: 480px) {
            .register-container {
                padding: 25px 20px;
            }

            .register-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

<%--<%--%>
<%--    String sql = "select * from user";--%>
<%--    DbUtils db = new DbUtils();--%>
<%--    ArrayList<HashMap<String, Object>> list = db.query(sql);--%>
<%--    boolean flag = true;--%>
<%--    for(HashMap<String,Object> map : list){--%>
<%--        uname = map.get("uname")--%>
<%--    }--%>
<%--%>--%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
</div>

<div class="register-container">
    <h1 class="register-title">创建 Steam 账户</h1>

    <form action="registerC" method="post" id="registerForm">
        <div class="form-group">
            <label class="form-label">用户名</label>
            <input type="text" id="username" name="uname" class="form-input" placeholder="请输入用户名" required>
            <div class="input-hint">4-16个字符，可使用字母、数字和下划线</div>
        </div>

        <div class="form-group">
            <label class="form-label">密码</label>
            <input type="password" id="password" name="upswd" class="form-input" placeholder="请输入密码" required>
            <div class="password-strength">
                <div class="strength-meter" id="strengthMeter"></div>
            </div>
            <div class="strength-text" id="strengthText">密码强度: 弱</div>
            <div class="input-hint">至少8位，包含字母和数字</div>
        </div>

        <div class="form-group">
            <label class="form-label">确认密码</label>
            <input type="password" id="confirm-password" name="confirm_upswd" class="form-input" placeholder="请再次输入密码" required>
            <div class="input-hint" id="passwordMatchHint"></div>
        </div>

        <div class="form-group">
            <div class="role-selector">
<%--                <div class="role-option">--%>
<%--                    <input type="radio" id="admin" name="sf" value="root" class="role-radio" required>--%>
<%--                    <label for="admin" class="role-label">管理员</label>--%>
<%--                </div>--%>
                <div class="role-option">
                    <input type="hidden" id="user" name="sf" value="user" class="role-radio">
<%--                    <label for="user" class="role-label">普通用户</label>--%>
                </div>
            </div>
        </div>
        <button type="submit" class="submit-btn">创建账户</button>
    </form>

    <div class="login-link">
        已有账号？<a href="Login.jsp">立即登录</a>
    </div>
</div>

<script>
    // 密码强度检测
    const passwordInput = document.getElementById('password');
    const strengthMeter = document.getElementById('strengthMeter');
    const strengthText = document.getElementById('strengthText');
    const confirmPasswordInput = document.getElementById('confirm-password');
    const passwordMatchHint = document.getElementById('passwordMatchHint');
    const buttons = document.querySelectorAll('.submit-btn') //绑定按钮，用来完善注册业务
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
    document.getElementById('registerForm').addEventListener('submit', function(e) {
        const username = document.getElementById('username').value;
        const password = passwordInput.value;
        const confirmPassword = confirmPasswordInput.value;

        // 用户名验证
        if (username.length < 4 || username.length > 16) {
            alert('用户名长度必须在4-16个字符之间');
            e.preventDefault();
            return false;
        }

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



    //用来查看用户名是否重复
    buttons.forEach(button =>{
        button.addEventListener('click',function(){

        })
    })
</script>
</body>
</html>