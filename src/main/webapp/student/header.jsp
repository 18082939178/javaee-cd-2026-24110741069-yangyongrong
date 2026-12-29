<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="brand">🎓 成绩管理系统</div>
    <div class="menu">
        <a href="${pageContext.request.contextPath}/student/index.jsp"
           class="${pageContext.request.requestURI.contains('/student/index.jsp') ? 'active' : ''}">首页</a>
        <a href="${pageContext.request.contextPath}/student/myScore"
           class="${pageContext.request.requestURI.contains('/student/myScore') ? 'active' : ''}">我的成绩</a>
    </div>
    <div class="user-info">
        <span>🧑‍🎓 <c:out value="${loginUser.name}"/>（学生）</span>
        <a href="${pageContext.request.contextPath}/changePwd">修改密码</a>
        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
    </div>
</nav>
