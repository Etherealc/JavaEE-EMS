<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 11:16
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改用户</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-tech">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">员工管理系统</a>
    </div>
</nav>
<div class="container">
    <div class="card-tech">
        <div class="card-header">
            <h4 class="mb-0">修改用户</h4>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/user/edit" method="post">
                <input type="hidden" name="id" value="${user.id}">
                <div class="mb-3">
                    <label class="form-label">用户名</label>
                    <input type="text" name="username" class="form-control" value="${user.username}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">密码（留空则不修改）</label>
                    <input type="password" name="password" class="form-control" placeholder="留空则不修改密码">
                </div>
                <div class="mb-3">
                    <label class="form-label">真实姓名</label>
                    <input type="text" name="realName" class="form-control" value="${user.realName}">
                </div>
                <div class="mb-3">
                    <label class="form-label">角色</label>
                    <select name="role" class="form-control">
                        <option value="user" ${user.role == 'user' ? 'selected' : ''}>普通用户</option>
                        <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>管理员</option>
                    </select>
                </div>
                <button type="submit" class="btn-tech-primary">保存</button>
                <a class="btn-tech-secondary" href="${pageContext.request.contextPath}/user/list">返回</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
