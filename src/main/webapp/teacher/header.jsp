<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="brand">🎓 成绩管理系统</div>
    <div class="menu">
        <a href="${pageContext.request.contextPath}/teacher/index.jsp"
           class="${pageContext.request.requestURI.contains('/teacher/index.jsp') ? 'active' : ''}">首页</a>
        <a href="${pageContext.request.contextPath}/teacher/score?action=list"
           class="${pageContext.request.requestURI.contains('/teacher/score') ? 'active' : ''}">成绩管理</a>
        <a href="${pageContext.request.contextPath}/teacher/stat"
           class="${pageContext.request.requestURI.contains('/teacher/stat') ? 'active' : ''}">成绩统计</a>
        <a href="${pageContext.request.contextPath}/teacher/student?action=list"
           class="${pageContext.request.requestURI.contains('/teacher/student') ? 'active' : ''}">学生管理</a>
        <a href="${pageContext.request.contextPath}/teacher/course?action=list"
           class="${pageContext.request.requestURI.contains('/teacher/course') ? 'active' : ''}">课程管理</a>
    </div>
    <div class="user-info">
        <span>👨‍🏫 <c:out value="${loginUser.name}"/>（教师）</span>
        <a href="${pageContext.request.contextPath}/changePwd">修改密码</a>
        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
    </div>
</nav>
