<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>订单提交成功</title>
    <style>
        body { font-family: Arial, sans-serif; line-height: 1.6; margin: 0; padding: 20px; background-color: #f4f4f4; text-align: center; }
        .container { max-width: 800px; margin: 50px auto; background: white; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); border-radius: 8px; }
        .success-icon { font-size: 60px; color: #4CAF50; margin-bottom: 20px; }
        h1 { color: #333; }
        .order-info { background: #f9f9f9; padding: 20px; border-radius: 5px; margin: 20px 0; }
        .btn { display: inline-block; padding: 10px 20px; background-color: #4CAF50; color: white; text-decoration: none; border-radius: 4px; margin: 10px 5px; }
        .btn:hover { background-color: #45a049; }
        .btn-secondary { background-color: #f44336; }
        .btn-secondary:hover { background-color: #d32f2f; }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-icon">✓</div>
        <h1>订单提交成功！</h1>
        <p>感谢您的购买，您的订单已成功提交。</p>
        <a href="user_main.jsp" class="btn">返回首页</a>
        <a href="orderC" class="btn btn-secondary">查看我的订单</a>
    </div>
</body>
</html>