<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>员工管理系统 - 首页</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-tech">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">员工管理系统</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/index">首页</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/employee/list">员工管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dept/list">部门管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/position/list">职位管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/user/list">用户管理</a></li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout">退出</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="welcome-tech">
        <div class="welcome-title">欢迎使用员工管理系统</div>
        <p class="welcome-text">
            本系统基于 <strong>SSM</strong>（Spring + SpringMVC + MyBatis）框架构建，
            提供员工、部门、岗位等一体化管理功能，助力企业数字化运营。
        </p>
        <p class="welcome-text" style="color: #ff6bb5; font-weight: 500; margin-top: 16px;">
            点击上方导航菜单，开始体验完整的 CRUD 操作吧！
        </p>
    </div>

    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-num">⚙️ SSM</div>
            <div class="stat-label">Spring + SpringMVC + MyBatis</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">📋 CRUD</div>
            <div class="stat-label">完整的增删改查 + 分页</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">🏛️ MVC</div>
            <div class="stat-label">三层架构 (Controller/Service/Mapper)</div>
        </div>
        <div class="stat-card">
            <div class="stat-num">📊 EIS</div>
            <div class="stat-label">企业信息管理 · 实战项目</div>
        </div>
    </div>

    <div class="footer-tech">
        © 2026 员工管理系统 · 基于 SSM 框架 · JavaEE 综合项目实践
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
