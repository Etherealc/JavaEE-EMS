<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/1
  Time: 11:18
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改部门</title>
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
            <h4 class="mb-0">修改部门</h4>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/dept/edit" method="post">
                <input type="hidden" name="id" value="${dept.id}">
                <div class="mb-3">
                    <label class="form-label">部门名称</label>
                    <input type="text" name="deptName" class="form-control" value="${dept.deptName}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">负责人</label>
                    <input type="text" name="manager" class="form-control" value="${dept.manager}">
                </div>
                <button type="submit" class="btn-tech-primary">保存</button>
                <a class="btn-tech-secondary" href="${pageContext.request.contextPath}/dept/list">返回</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
