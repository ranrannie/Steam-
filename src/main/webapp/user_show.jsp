<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Steam 游戏库</title>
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
        .container {
            max-width: 1400px;
            margin: 30px auto;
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

        /* 游戏网格布局 */
        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
            margin-bottom: 50px;
        }

        /* 游戏卡片 */
        .game-card {
            background: var(--steam-card);
            border-radius: 4px;
            overflow: hidden;
            border: 1px solid var(--steam-border);
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(3px);
            position: relative;
        }

        .game-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 25px rgba(26, 159, 255, 0.3);
            background: var(--steam-card-hover);
            border-color: var(--steam-blue);
        }

        .game-image {
            width: 100%;
            height: 180px;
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
            padding: 20px;
        }

        .game-name {
            font-size: 20px;
            font-weight: 600;
            color: var(--steam-text-light);
            margin-bottom: 10px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .game-meta {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .game-price {
            font-weight: 600;
            color: var(--steam-green);
            font-size: 18px;
        }

        .game-type {
            background: rgba(26, 159, 255, 0.2);
            color: var(--steam-blue);
            padding: 4px 10px;
            border-radius: 2px;
            font-size: 14px;
        }

        .game-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
        }

        .action-btn {
            padding: 8px 15px;
            text-decoration: none;
            border-radius: 2px;
            font-weight: 500;
            font-size: 14px;
            transition: all 0.2s ease;
            border: 1px solid transparent;
        }

        .detail-btn {
            background: rgba(38, 81, 130, 0.7);
            color: #b3d9ff;
        }

        .detail-btn:hover {
            background: rgba(58, 110, 170, 0.7);
            color: white;
            border-color: var(--steam-blue);
        }

        .cart-btn {
            background: rgba(110, 80, 38, 0.7);
            color: #ffd49a;
        }

        .cart-btn:hover {
            background: rgba(140, 100, 48, 0.7);
            color: #ffebc6;
            border-color: #ffb86b;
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

        /* 筛选和搜索区域 */
        .filters {
            display: flex;
            justify-content: space-between;
            margin-bottom: 30px;
            padding: 15px;
            background: rgba(10, 25, 40, 0.3);
            border-radius: 4px;
            border: 1px solid var(--steam-border);
        }

        .search-box {
            display: flex;
            align-items: center;
            width: 300px;
        }

        .search-input {
            width: 100%;
            padding: 10px 15px;
            background: rgba(10, 25, 40, 0.6);
            border: 1px solid var(--steam-border);
            border-radius: 2px;
            color: var(--steam-text-light);
            font-size: 15px;
        }

        .search-btn {
            padding: 10px 15px;
            background: rgba(38, 81, 130, 0.7);
            color: #b3d9ff;
            border: none;
            border-radius: 0 2px 2px 0;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .search-btn:hover {
            background: rgba(58, 110, 170, 0.7);
            color: white;
        }

        .sort-select {
            padding: 10px 15px;
            background: rgba(10, 25, 40, 0.6);
            border: 1px solid var(--steam-border);
            border-radius: 2px;
            color: var(--steam-text-light);
            font-size: 15px;
        }

        /* 响应式设计 */
        @media (max-width: 1200px) {
            .games-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                gap: 25px;
            }
        }

        @media (max-width: 992px) {
            .filters {
                flex-direction: column;
                gap: 15px;
            }

            .search-box {
                width: 100%;
            }
        }

        @media (max-width: 768px) {
            .steam-header {
                padding: 0 20px;
                flex-wrap: wrap;
                height: auto;
                padding: 15px 20px;
            }

            .container {
                padding: 0 20px;
            }

            .games-grid {
                grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
                gap: 20px;
            }

            .bottom-nav {
                flex-direction: column;
                align-items: center;
                gap: 15px;
            }
        }

        @media (max-width: 480px) {
            .games-grid {
                grid-template-columns: 1fr;
            }

            .page-title {
                font-size: 28px;
            }

            .game-actions {
                flex-direction: column;
                gap: 10px;
            }

            .action-btn {
                width: 100%;
                text-align: center;
            }
        }

        /* Steam动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .game-card {
            animation: fadeIn 0.5s ease-out forwards;
        }

        .game-card:nth-child(1) { animation-delay: 0.1s; }
        .game-card:nth-child(2) { animation-delay: 0.2s; }
        .game-card:nth-child(3) { animation-delay: 0.3s; }
        .game-card:nth-child(4) { animation-delay: 0.4s; }
        .game-card:nth-child(5) { animation-delay: 0.5s; }
        .game-card:nth-child(6) { animation-delay: 0.6s; }


        /* 新增筛选器样式 */
        .filter-container {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
            padding: 15px;
            background: rgba(10, 25, 40, 0.3);
            border-radius: 4px;
            border: 1px solid var(--steam-border);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            min-width: 200px;
        }

        .filter-label {
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--steam-text-light);
        }

        .filter-select {
            padding: 10px 15px;
            background: rgba(10, 25, 40, 0.6);
            border: 1px solid var(--steam-border);
            border-radius: 2px;
            color: var(--steam-text-light);
            font-size: 15px;
            cursor: pointer;
        }

        .filter-btn {
            padding: 10px 20px;
            background: rgba(38, 81, 130, 0.7);
            color: #b3d9ff;
            border: none;
            border-radius: 2px;
            cursor: pointer;
            transition: all 0.2s ease;
            align-self: flex-end;
        }

        .filter-btn:hover {
            background: rgba(58, 110, 170, 0.7);
            color: white;
        }

        .reset-btn {
            background: rgba(110, 38, 46, 0.7);
            color: #ff9a9a;
        }

        .reset-btn:hover {
            background: rgba(140, 48, 56, 0.7);
            color: #ffc6c6;
        }

        /* 游戏类型标签 */
        .type-tag {
            display: inline-block;
            padding: 4px 10px;
            background: rgba(26, 159, 255, 0.2);
            color: var(--steam-blue);
            border-radius: 12px;
            font-size: 14px;
            margin-right: 8px;
            margin-bottom: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .type-tag:hover {
            background: rgba(26, 159, 255, 0.4);
            color: white;
        }

        .type-tag.active {
            background: var(--steam-blue);
            color: white;
        }

        /* 排序指示器 */
        .sort-indicator {
            display: inline-block;
            margin-left: 5px;
            font-size: 12px;
        }
    </style>
</head>
<body>
<%
    Object obj = request.getAttribute("list");
    session.setAttribute("list", obj);
    ArrayList<HashMap<String,Object>> list = (ArrayList<HashMap<String,Object>>) obj;
    String uname = "";
    if(session.getAttribute("uname") != null){
        uname = session.getAttribute("uname").toString();
    }else{
        System.out.println("uname in user_show have a bug in session");
    }

    // 获取所有游戏类型（用于筛选）
    java.util.Set<String> gameTypes = new java.util.HashSet<>();
    for(HashMap<String,Object> map : list) {
        gameTypes.add(map.get("gtype").toString());
    }
%>

<!-- Steam顶部导航栏 -->
<div class="steam-header">
    <div class="steam-logo">STEAM</div>
    <div class="user-info">
        <span class="user-icon">👤</span> <%= uname %>
    </div>
</div>

<div class="container">
    <h1 class="page-title">游戏库</h1>

    <!-- 筛选和搜索区域 -->
    <div class="filters">
        <div class="search-box">
            <input type="text" class="search-input" id="searchInput" placeholder="搜索游戏...">
            <button class="search-btn" id="searchBtn">搜索</button>
        </div>

        <div class="sort-options">
            <select class="sort-select" id="sortSelect">
                <option value="default">默认排序</option>
                <option value="price-asc">价格从低到高</option>
                <option value="price-desc">价格从高到低</option>
                <option value="name-asc">名称 A-Z</option>
                <option value="name-desc">名称 Z-A</option>
            </select>
        </div>
    </div>

    <!-- 游戏类型筛选器 -->
    <div class="filter-container">
        <div class="filter-group">
            <label class="filter-label">游戏类型</label>
            <div class="type-tags">
                <span class="type-tag active" data-type="all">全部</span>
                <% for (String type : gameTypes) { %>
                <span class="type-tag" data-type="<%= type %>"><%= type %></span>
                <% } %>
            </div>
        </div>
    </div>

    <!-- 游戏网格 -->
    <div class="games-grid" id="gamesGrid">
        <%
            for(HashMap<String,Object> map : list) {
                String gameId = map.get("id").toString();
                String gameName = map.get("gname").toString();
                String gameType = map.get("gtype").toString();
                // 修复：使用 BigDecimal 的 doubleValue() 方法
                BigDecimal priceBigDecimal = (BigDecimal) map.get("gprice");
                double gamePrice = priceBigDecimal.doubleValue();
                String gamePic = map.get("gpic").toString();
        %>
        <div class="game-card" data-type="<%= gameType %>" data-price="<%= gamePrice %>" data-name="<%= gameName %>">
            <!-- 点击游戏图片进入游戏详细界面 -->
            <a href="showDetil?id=<%= gameId %>">
                <div class="game-image">
                    <img src="img/<%= map.get("gpic") %>" alt="<%= map.get("gname") %>">
                    <div class="game-overlay">查看详情</div>
                </div>
            </a>

            <div class="game-info">
                <h3 class="game-name"><%= map.get("gname") %></h3>

                <div class="game-meta">
                    <div class="game-price">¥ <%= map.get("gprice") %></div>
                    <div class="game-type"><%= map.get("gtype") %></div>
                </div>

                <div class="game-actions">
                    <a href="showDetil?id=<%= gameId %>" class="action-btn detail-btn">查看详情</a>
                    <a href="cartC?id=<%=gameId%>&gname=<%=gameName%>&gtype=<%=gameType%>&gprice=<%=gamePrice%>&gpic=<%=gamePic%>" class="action-btn cart-btn">加入购物车</a>
                </div>
            </div>
        </div>
        <%
            }
        %>
    </div>

    <div class="bottom-nav">
        <a href="index.html" class="nav-link">返回登录</a>
        <a href="user_main.jsp" class="nav-link">返回用户界面</a>
    </div>
</div>

<script>
    // 保存所有游戏卡片
    let allGameCards = Array.from(document.querySelectorAll('.game-card'));

    // 为所有游戏图片添加点击事件
    function initImageClickEvents() {
        document.querySelectorAll('.game-image').forEach(img => {
            img.addEventListener('click', function(e) {
                this.closest('.game-card').style.transform = 'scale(1.02)';
                setTimeout(() => {
                    this.closest('.game-card').style.transform = '';
                }, 300);
            });
        });
    }

    // 筛选和排序函数
    function filterAndSortGames() {
        const searchTerm = document.getElementById('searchInput').value.toLowerCase();
        const sortOption = document.getElementById('sortSelect').value;
        const selectedType = document.querySelector('.type-tag.active').dataset.type;

        const gamesGrid = document.getElementById('gamesGrid');

        // 筛选游戏
        const filteredGames = allGameCards.filter(game => {
            const gameName = game.querySelector('.game-name').textContent.toLowerCase();
            const gameType = game.dataset.type;

            // 类型筛选
            if (selectedType !== 'all' && gameType !== selectedType) {
                return false;
            }

            // 搜索筛选
            if (searchTerm && !gameName.includes(searchTerm)) {
                return false;
            }

            return true;
        });

        // 排序游戏
        filteredGames.sort((a, b) => {
            const aPrice = parseFloat(a.dataset.price);
            const bPrice = parseFloat(b.dataset.price);
            const aName = a.dataset.name.toLowerCase();
            const bName = b.dataset.name.toLowerCase();

            switch (sortOption) {
                case 'price-asc':
                    return aPrice - bPrice;
                case 'price-desc':
                    return bPrice - aPrice;
                case 'name-asc':
                    return aName.localeCompare(bName);
                case 'name-desc':
                    return bName.localeCompare(aName);
                default:
                    return 0;
            }
        });

        // 清空网格
        gamesGrid.innerHTML = '';

        // 添加筛选排序后的游戏卡片
        filteredGames.forEach(game => {
            gamesGrid.appendChild(game);
        });

        // 重新初始化图片点击事件
        initImageClickEvents();
    }

    // 初始化函数
    function initPage() {
        // 初始化图片点击事件
        initImageClickEvents();

        // 搜索按钮事件
        document.getElementById('searchBtn').addEventListener('click', filterAndSortGames);

        // 搜索输入框回车事件
        document.getElementById('searchInput').addEventListener('keyup', function(e) {
            if (e.key === 'Enter') {
                filterAndSortGames();
            }
        });

        // 排序选择事件
        document.getElementById('sortSelect').addEventListener('change', function() {
            filterAndSortGames();
            updateSortIndicator();
        });

        // 类型标签事件
        document.querySelectorAll('.type-tag').forEach(tag => {
            tag.addEventListener('click', function() {
                // 移除所有active类
                document.querySelectorAll('.type-tag').forEach(t => {
                    t.classList.remove('active');
                });
                // 添加active类到当前标签
                this.classList.add('active');

                filterAndSortGames();
            });
        });

        // 更新排序指示器
        updateSortIndicator();
    }

    // 更新排序指示器
    function updateSortIndicator() {
        const sortSelect = document.getElementById('sortSelect');
        const options = sortSelect.querySelectorAll('option');

        // 移除所有排序指示器
        options.forEach(option => {
            option.textContent = option.textContent.replace(' ↑', '').replace(' ↓', '');
        });

        // 添加当前排序指示器
        const selectedOption = sortSelect.options[sortSelect.selectedIndex];
        switch (sortSelect.value) {
            case 'price-asc':
                selectedOption.textContent += ' ↑';
                break;
            case 'price-desc':
                selectedOption.textContent += ' ↓';
                break;
            case 'name-asc':
                selectedOption.textContent += ' ↑';
                break;
            case 'name-desc':
                selectedOption.textContent += ' ↓';
                break;
        }
    }

    // 页面加载完成后初始化
    document.addEventListener('DOMContentLoaded', initPage);
</script>
</body>
</html>