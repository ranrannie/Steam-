<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>网站开场动画演示</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            height: 100vh;
            overflow: hidden;
            background: linear-gradient(135deg, #1a2a6c, #b21f1f, #1a2a6c);
        }

        /* 开场动画容器样式 */
        #splash-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1000;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: rgba(0, 0, 0, 0.9);
            opacity: 1;
            transition: opacity 1s ease-in-out;
        }

        #splash-container.hidden {
            opacity: 0;
            pointer-events: none;
        }

        /* 视频容器 */
        #intro-video {
            max-width: 90%;
            max-height: 85vh;
            border-radius: 12px;
            box-shadow: 0 10px 50px rgba(0, 0, 0, 0.8);
            outline: 2px solid rgba(255, 255, 255, 0.2);
        }

        /* 控制按钮 */
        .controls {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 15px;
            padding: 15px;
            background: rgba(0, 0, 0, 0.5);
            border-radius: 50px;
            backdrop-filter: blur(10px);
        }

        .control-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            border: none;
            background: rgba(255, 255, 255, 0.15);
            color: white;
            font-size: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .control-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.1);
        }

        /* 主要内容 */
        #main-content {
            padding: 40px;
            color: white;
            text-align: center;
            display: none;
        }

        h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.5);
            background: linear-gradient(to right, #ff7e5f, #feb47b);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 20px auto;
            line-height: 1.7;
        }

        /* 媒体查询 */
        @media (max-width: 768px) {
            #intro-video {
                max-width: 95%;
                max-height: 70vh;
            }

            .controls {
                bottom: 10px;
            }

            .control-btn {
                width: 45px;
                height: 45px;
            }

            h1 {
                font-size: 2.5rem;
            }
        }

        @media (max-width: 480px) {
            #intro-video {
                max-width: 98%;
                max-height: 60vh;
            }

            .controls {
                bottom: 5px;
                gap: 10px;
                padding: 10px;
            }

            .control-btn {
                width: 40px;
                height: 40px;
                font-size: 18px;
            }
        }

        /* 加载动画 */
        #loader {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            display: none;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 5px solid rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            border-top-color: #ff7e5f;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
<!-- 开场动画容器 -->
<div id="splash-container">
    <div id="loader">
        <div class="spinner"></div>
    </div>
    <video id="intro-video" muted playsinline>
        <source src="assets/intro.mp4" type="video/mp4">
        您的浏览器不支持视频播放。
    </video>
    <div class="controls">
        <button class="control-btn" id="play-pause">⏯️</button>
        <button class="control-btn" id="skip-btn">⏩</button>
        <button class="control-btn" id="replay-btn">🔁</button>
    </div>
</div>

<!-- 页面内容 -->
<div id="main-content">
    <h1>欢迎来到我的网站</h1>
    <p>开场动画已结束，现在可以体验完整内容。这是一个包含响应式设计和播放控制的MP4开场动画实现示例。</p>
    <p>在实际应用中，您可以替换视频源并添加您的实际内容。</p>
</div>

<script>
    // DOM元素引用
    const splashContainer = document.getElementById('splash-container');
    const video = document.getElementById('intro-video');
    const loader = document.getElementById('loader');
    const playPauseBtn = document.getElementById('play-pause');
    const skipBtn = document.getElementById('skip-btn');
    const replayBtn = document.getElementById('replay-btn');
    const mainContent = document.getElementById('main-content');

    // 显示加载动画
    loader.style.display = 'block';

    // 视频加载完成处理
    video.addEventListener('canplay', () => {
        loader.style.display = 'none';
        video.play().catch(error => {
            console.log('自动播放失败:', error.message);
        });
    });

    // 播放/暂停切换
    playPauseBtn.addEventListener('click', () => {
        if (video.paused) {
            video.play();
            playPauseBtn.innerHTML = '⏸️';
        } else {
            video.pause();
            playPauseBtn.innerHTML = '⏯️';
        }
    });

    // 跳过开场动画
    skipBtn.addEventListener('click', endSplash);

    // 重新播放动画
    replayBtn.addEventListener('click', () => {
        video.currentTime = 0;
        video.play();
        playPauseBtn.innerHTML = '⏸️';
        splashContainer.classList.remove('hidden');
    });

    // 视频播放完成时触发
    video.addEventListener('ended', endSplash);

    // 结束开场动画的函数
    function endSplash() {
        splashContainer.classList.add('hidden');
        mainContent.style.display = 'block';
    }

    // 处理移动端兼容性 - 有些浏览器需要用户交互才能播放视频
    document.body.addEventListener('touchstart', function init() {
        if (video.paused && splashContainer.classList.contains('hidden') === false) {
            video.play();
            playPauseBtn.innerHTML = '⏸️';
        }
        document.body.removeEventListener('touchstart', init);
    });
</script>
</body>
</html>