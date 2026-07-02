<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 11:15
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>新增用户</title>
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
      <h4 class="mb-0">新增用户</h4>
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/user/add" method="post">
        <div class="mb-3">
          <label class="form-label">用户名</label>
          <input type="text" name="username" class="form-control" placeholder="请输入用户名" required>
        </div>
        <div class="mb-3">
          <label class="form-label">密码</label>
          <input type="password" name="password" class="form-control" placeholder="请输入密码" required>
        </div>
        <div class="mb-3">
          <label class="form-label">真实姓名</label>
          <input type="text" name="realName" class="form-control" placeholder="请输入真实姓名">
        </div>
        <div class="mb-3">
          <label class="form-label">角色</label>
          <select name="role" class="form-control">
            <option value="user">普通用户</option>
            <option value="admin">管理员</option>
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
