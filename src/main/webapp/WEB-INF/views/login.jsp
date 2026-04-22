<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login - Shringar Beauty Salon</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css?v=20260422-1">
</head>
<body class="login-body">
    <div class="login-card">
        <div class="login-logo-wrap">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="Shringar Logo" class="login-logo">
        </div>

        <div class="gold-rule">
            <span></span>
            <span class="diamond-mark">SHRINGAR</span>
            <span></span>
        </div>

        <h2 class="login-title">Welcome Back</h2>

        <c:if test="${not empty param.message}">
            <div class="login-alert login-alert--success">${param.message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="login-alert login-alert--error">${error}</div>
        </c:if>

        <form class="login-form" action="${pageContext.request.contextPath}/login" method="post">
            <div class="login-input-group">
                <span class="login-input-label">User</span>
                <input type="text" name="identity" value="${identity}" placeholder="Email or Phone">
            </div>
            <div class="login-input-group">
                <span class="login-input-label">Pass</span>
                <input type="password" name="password" placeholder="Password">
            </div>
            <button type="submit" class="login-btn">Login</button>
        </form>

        <p class="login-links">
            New here? <a href="${pageContext.request.contextPath}/register">Create an account</a>
        </p>
        <p class="login-links login-links--nav">
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <span>|</span>
            <a href="${pageContext.request.contextPath}/appointment">Appointment</a>
            <span>|</span>
            <a href="${pageContext.request.contextPath}/register">Register</a>
        </p>
    </div>
</body>
</html>
