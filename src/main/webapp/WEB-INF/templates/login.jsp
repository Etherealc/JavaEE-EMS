<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>员工管理系统 - 登录</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body class="login-body">
    <div class="login-card-tech">
        <div class="login-title">员工管理系统</div>
        <div class="login-subtitle">EMS · 欢迎登录</div>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert-tech-danger">用户名或密码错误</div>
        <% } %>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-4">
                <label class="form-label">用户名</label>
                <input type="text" name="username" class="form-control" placeholder="请输入用户名" required>
            </div>
            <div class="mb-4">
                <label class="form-label">密码</label>
                <input type="password" name="password" class="form-control" placeholder="请输入密码" required>
            </div>
            <button type="submit" class="btn-tech-primary w-100">登 录</button>
        </form>
    </div>
</body>
</html>
