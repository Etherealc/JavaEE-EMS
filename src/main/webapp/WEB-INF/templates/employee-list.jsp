<%--
  Created by IntelliJ IDEA.
  User: ykx
  Date: 2026/7/2
  Time: 11:06
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>员工管理</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-tech">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">员工管理系统</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/employee/list">员工管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dept/list">部门管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/position/list">职位管理</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/user/list">用户管理</a></li>
            </ul>
        </div>
    </div>
</nav>
<div class="container">
    <div class="card-tech">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4 class="mb-0">员工管理</h4>
            <a class="btn-tech-primary btn-tech-sm" href="${pageContext.request.contextPath}/employee/add">+ 新增员工</a>
        </div>
        <div class="card-body">
            <%-- 搜索栏 --%>
            <form action="${pageContext.request.contextPath}/employee/list" method="get" class="row g-3 mb-3">
                <input type="hidden" name="page" value="1">
                <div class="col-md-3">
                    <input type="text" name="empName" class="form-control" placeholder="员工姓名" value="${empName}">
                </div>
                <div class="col-md-3">
                    <select name="deptId" class="form-control">
                        <option value="">全部部门</option>
                        <c:forEach items="${deptList}" var="dept">
                            <option value="${dept.id}" ${dept.id == deptId ? 'selected' : ''}>${dept.deptName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <select name="positionId" class="form-control">
                        <option value="">全部职位</option>
                        <c:forEach items="${positionList}" var="pos">
                            <option value="${pos.id}" ${pos.id == positionId ? 'selected' : ''}>${pos.positionName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <button type="submit" class="btn-tech-primary btn-tech-sm">搜索</button>
                    <a class="btn-tech-secondary btn-tech-sm" href="${pageContext.request.contextPath}/employee/list">重置</a>
                </div>
            </form>

            <%-- 批量删除表单 --%>
            <form id="batchForm" action="${pageContext.request.contextPath}/employee/batchDelete" method="post">
                <table class="table-tech w-100">
                    <thead>
                    <tr>
                        <th><input type="checkbox" id="selectAll"></th>
                        <th>编号</th>
                        <th>姓名</th>
                        <th>性别</th>
                        <th>电话</th>
                        <th>所属部门</th>
                        <th>所属职位</th>
                        <th>入职日期</th>
                        <th>薪资</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${pageResult.data}" var="emp">
                        <tr>
                            <td><input type="checkbox" name="ids" value="${emp.id}"></td>
                            <td>${emp.id}</td>
                            <td>${emp.empName}</td>
                            <td>${emp.gender == 'M' ? '男' : '女'}</td>
                            <td>${emp.phone}</td>
                            <td>${emp.dept.deptName}</td>
                            <td>${emp.position.positionName}</td>
                            <td><fmt:formatDate value="${emp.hireDate}" pattern="yyyy-MM-dd"/></td>
                            <td>${emp.salary}</td>
                            <td>${emp.status == 1 ? '在职' : '离职'}</td>
                            <td>
                                <div class="btn-group-tech">
                                    <a class="btn-tech-warning btn-tech-sm" href="${pageContext.request.contextPath}/employee/edit/${emp.id}">修改</a>
                                    <a class="btn-tech-danger btn-tech-sm" href="${pageContext.request.contextPath}/employee/delete/${emp.id}" onclick="return confirm('确认删除？')">删除</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty pageResult.data}">
                        <tr>
                            <td colspan="11" style="text-align:center; color:#999;">暂无数据</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </form>

            <%-- 批量删除 + 分页 --%>
            <div class="d-flex justify-content-between align-items-center mt-3">
                <div>
                    <button class="btn-tech-danger btn-tech-sm" onclick="batchDelete()">批量删除</button>
                    <span class="ms-2" style="color:#999;">共 ${pageResult.total} 条记录</span>
                </div>
                <c:if test="${pageResult.totalPages > 1}">
                    <nav>
                        <ul class="pagination mb-0" style="gap:4px;">
                            <c:if test="${pageResult.page > 1}">
                                <li><a class="btn-tech-secondary btn-tech-sm" href="?page=${pageResult.page-1}&pageSize=${pageResult.pageSize}&empName=${empName}&deptId=${deptId}&positionId=${positionId}">上一页</a></li>
                            </c:if>
                            <c:forEach begin="1" end="${pageResult.totalPages}" var="p">
                                <li><a class="btn-tech-sm ${p == pageResult.page ? 'btn-tech-primary' : 'btn-tech-secondary'}" href="?page=${p}&pageSize=${pageResult.pageSize}&empName=${empName}&deptId=${deptId}&positionId=${positionId}">${p}</a></li>
                            </c:forEach>
                            <c:if test="${pageResult.page < pageResult.totalPages}">
                                <li><a class="btn-tech-secondary btn-tech-sm" href="?page=${pageResult.page+1}&pageSize=${pageResult.pageSize}&empName=${empName}&deptId=${deptId}&positionId=${positionId}">下一页</a></li>
                            </c:if>
                        </ul>
                    </nav>
                </c:if>
            </div>
        </div>
    </div>
</div>
<script>
    document.getElementById('selectAll')?.addEventListener('click', function() {
        document.querySelectorAll('input[name="ids"]').forEach(cb => cb.checked = this.checked);
    });
    function batchDelete() {
        const checked = document.querySelectorAll('input[name="ids"]:checked');
        if (checked.length === 0) {
            alert('请先选择要删除的员工');
            return;
        }
        if (confirm('确认批量删除选中的 ' + checked.length + ' 条记录？')) {
            document.getElementById('batchForm').submit();
        }
    }
</script>
</body>
</html>
