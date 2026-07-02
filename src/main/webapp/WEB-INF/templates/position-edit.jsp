<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 9:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改职位</title>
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
            <h4 class="mb-0">修改职位</h4>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/position/edit" method="post">
                <input type="hidden" name="id" value="${position.id}">
                <div class="mb-3">
                    <label class="form-label">职位名称</label>
                    <input type="text" name="positionName" class="form-control" value="${position.positionName}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">所属部门</label>
                    <select name="deptId" class="form-control" required>
                        <option value="">请选择部门</option>
                        <c:forEach items="${deptList}" var="dept">
                            <option value="${dept.id}" ${dept.id == position.deptId ? 'selected' : ''}>${dept.deptName}</option>
                        </c:forEach>
                    </select>
                </div>
                <button type="submit" class="btn-tech-primary">保存</button>
                <a class="btn-tech-secondary" href="${pageContext.request.contextPath}/position/list">返回</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
