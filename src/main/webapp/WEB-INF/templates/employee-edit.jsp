<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 11:07
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改员工</title>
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
            <h4 class="mb-0">修改员工</h4>
        </div>
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/employee/edit" method="post">
                <input type="hidden" name="id" value="${employee.id}">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">姓名</label>
                        <input type="text" name="empName" class="form-control" value="${employee.empName}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">性别</label>
                        <select name="gender" class="form-control" required>
                            <option value="">请选择</option>
                            <option value="M" ${employee.gender == 'M' ? 'selected' : ''}>男</option>
                            <option value="F" ${employee.gender == 'F' ? 'selected' : ''}>女</option>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">出生日期</label>
                        <input type="date" name="birthday" class="form-control" value="<fmt:formatDate value='${employee.birthday}' pattern='yyyy-MM-dd'/>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">电话</label>
                        <input type="text" name="phone" class="form-control" value="${employee.phone}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">邮箱</label>
                        <input type="email" name="email" class="form-control" value="${employee.email}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">地址</label>
                        <input type="text" name="address" class="form-control" value="${employee.address}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">所属部门</label>
                        <select name="deptId" class="form-control" required>
                            <option value="">请选择部门</option>
                            <c:forEach items="${deptList}" var="dept">
                                <option value="${dept.id}" ${dept.id == employee.deptId ? 'selected' : ''}>${dept.deptName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">所属职位</label>
                        <select name="positionId" class="form-control" required>
                            <option value="">请选择职位</option>
                            <c:forEach items="${positionList}" var="pos">
                                <option value="${pos.id}" ${pos.id == employee.positionId ? 'selected' : ''}>${pos.positionName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">入职日期</label>
                        <input type="date" name="hireDate" class="form-control" value="<fmt:formatDate value='${employee.hireDate}' pattern='yyyy-MM-dd'/>">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">薪资</label>
                        <input type="number" step="0.01" name="salary" class="form-control" value="${employee.salary}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">状态</label>
                        <select name="status" class="form-control">
                            <option value="1" ${employee.status == 1 ? 'selected' : ''}>在职</option>
                            <option value="0" ${employee.status == 0 ? 'selected' : ''}>离职</option>
                        </select>
                    </div>
                </div>
                <button type="submit" class="btn-tech-primary">保存</button>
                <a class="btn-tech-secondary" href="${pageContext.request.contextPath}/employee/list">返回</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
