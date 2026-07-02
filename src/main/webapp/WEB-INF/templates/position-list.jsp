<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 9:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>职位管理</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-tech">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">员工管理系统</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/employee/list">员工管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dept/list">部门管理</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/position/list">职位管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/user/list">用户管理</a></li>
            </ul>
        </div>
    </div>
</nav>
<div class="container">
    <div class="card-tech">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4 class="mb-0">职位管理</h4>
            <a class="btn-tech-primary btn-tech-sm" href="${pageContext.request.contextPath}/position/add">+ 新增职位</a>
        </div>
        <div class="card-body">
            <table class="table-tech w-100">
                <thead>
                <tr>
                    <th>编号</th>
                    <th>职位名称</th>
                    <th>所属部门</th>
                    <th>创建时间</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${list}" var="position">
                    <tr>
                        <td>${position.id}</td>
                        <td>${position.positionName}</td>
                        <td>${position.dept.deptName}</td>
                        <td>${position.createTime}</td>
                        <td>
                            <div class="btn-group-tech">
                                <a class="btn-tech-warning btn-tech-sm" href="${pageContext.request.contextPath}/position/edit/${position.id}">修改</a>
                                <a class="btn-tech-danger btn-tech-sm" href="${pageContext.request.contextPath}/position/delete/${position.id}" onclick="return confirm('确认删除？')">删除</a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
