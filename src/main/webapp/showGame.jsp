<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam 游戏库管理</title>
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

        .admin-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .steam-btn {
            padding: 8px 20px;
            border-radius: 2px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .home-btn {
            background: rgba(23, 40, 60, 0.7);
            color: var(--steam-text-light);
            border: 1px solid var(--steam-border);
        }

        .home-btn:hover {
            background: rgba(58, 94, 137, 0.5);
            border-color: var(--steam-blue);
        }

        .logout-btn {
            background: rgba(110, 38, 46, 0.7);
            color: #ff6b6b;
            border: 1px solid #e74c3c;
        }

        .logout-btn:hover {
            background: rgba(140, 48, 56, 0.7);
            color: #ff8a8a;
        }

        /* 主容器 */
        .admin-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 30px;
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

        /* 游戏列表 - Steam卡片风格 */
        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .game-card {
            background: var(--steam-card);
            border-radius: 4px;
            overflow: hidden;
            border: 1px solid var(--steam-border);
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
        }

        .game-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
            background: var(--steam-card-hover);
            border-color: var(--steam-blue);
        }

        .game-image {
            width: 100%;
            height: 160px;
            display: block;
            position: relative;
            overflow: hidden;
            background: #000;
        }

        .game-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .game-card:hover .game-image img {
            transform: scale(1.05);
        }

        .game-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.3);
            transition: background 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 16px;
            text-shadow: 0 0 5px rgba(0, 0, 0, 0.7);
            opacity: 0;
        }

        .game-card:hover .game-overlay {
            opacity: 1;
            background: rgba(0, 0, 0, 0.5);
        }

        .game-info {
            padding: 15px;
        }

        .game-name {
            font-size: 18px;
            font-weight: 600;
            color: var(--steam-text-light);
            margin-bottom: 12px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .game-actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            padding-top: 5px;
        }

        .action-btn {
            display: block;
            text-align: center;
            padding: 8px 15px;
            text-decoration: none;
            border-radius: 2px;
            font-weight: 500;
            font-size: 14px;
            transition: all 0.2s ease;
            border: 1px solid transparent;
        }

        .edit-btn {
            background: rgba(38, 81, 130, 0.7);
            color: #b3d9ff;
        }

        .edit-btn:hover {
            background: rgba(58, 110, 170, 0.7);
            color: white;
            border-color: var(--steam-blue);
        }

        .delete-btn {
            background: rgba(110, 38, 46, 0.7);
            color: #ff9a9a;
        }

        .delete-btn:hover {
            background: rgba(140, 48, 56, 0.7);
            color: #ffc6c6;
            border-color: #ff6b6b;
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
            .games-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                gap: 20px;
            }

            .steam-header {
                padding: 0 20px;
            }
        }

        @media (max-width: 768px) {
            .games-grid {
                grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            }

            .steam-header {
                flex-wrap: wrap;
                height: auto;
                padding: 15px 20px;
            }

            .admin-actions {
                width: 100%;
                justify-content: flex-end;
                padding-top: 15px;
            }

            .bottom-nav {
                flex-direction: column;
                align-items: center;
                gap: 15px;
            }
        }

        @media (max-width: 480px) {
            .admin-container {
                padding: 0 20px;
            }

            .games-grid {
                grid-template-columns: 1fr;
            }

            .page-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<%
    Object obj = request.getAttribute("list");
    session.setAttribute("list",obj);
    ArrayList<HashMap<String,Object>> list = (ArrayList<HashMap<String,Object>>) obj;
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM ADMIN</div>
    <div class="admin-actions">
        <a href="root_main.jsp" class="steam-btn home-btn">管理员面板</a>
        <a href="index.html" class="steam-btn logout-btn">退出登录</a>
    </div>
</div>

<div class="admin-container">
    <h1 class="page-title">游戏库管理</h1>

    <div class="games-grid">
        <%
            for(HashMap<String,Object> map:list){
        %>
        <div class="game-card">
            <!-- 点击游戏图片进入游戏详细界面 -->
            <a href="#">
                <div class="game-image">
                    <img src="img/<%=map.get("gpic")%>" alt="<%=map.get("gname")%>">
                    <div class="game-overlay">查看详情</div>
                </div>
            </a>

            <div class="game-info">
                <h3 class="game-name"><%=map.get("gname")%></h3>

                <div class="game-actions">
                    <a href="xiugaiC?id=<%=map.get("id")%>" class="action-btn edit-btn">修改游戏信息</a>
                    <a onclick="return confirmDelete()" href="shanchuC?id=<%=map.get("id")%>" class="action-btn delete-btn">删除游戏</a>
                </div>
            </div>
        </div>
        <%
            }
        %>
    </div>

    <div class="bottom-nav">
        <a href="index.html" class="nav-link">返回登录页面</a>
        <a href="root_main.jsp" class="nav-link">返回管理员面板</a>
    </div>
</div>

<script>
    function confirmDelete() {
        return confirm("确定要永久删除该游戏吗？此操作不可撤销！");
    }

    // 为所有游戏图片添加点击事件（实际开发中需要替换为真实链接）
    document.querySelectorAll('.game-image').forEach(img => {
        img.addEventListener('click', function(e) {
            e.preventDefault();
            alert('在实际应用中，这里将跳转到游戏详细页面\n游戏ID: ' +
                this.closest('.game-card').querySelector('.delete-btn').href.split('id=')[1]);
        });
    });
</script>
</body>
</html>