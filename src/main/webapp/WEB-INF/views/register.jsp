<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Shringar Beauty Salon</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css?v=20260422-1">
</head>
<body class="login-body">
    <div class="login-card">
        <div class="login-logo-wrap">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="Shringar Logo" class="login-logo">
        </div>

        <div class="gold-rule">
            <span></span>
            <span class="diamond-mark">CREATE ACCOUNT</span>
            <span></span>
        </div>

        <h2 class="login-title">Join Shringar</h2>

        <c:if test="${not empty error}">
            <div class="login-alert login-alert--error">${error}</div>
        </c:if>

        <form class="login-form" action="${pageContext.request.contextPath}/register" method="post">
            <div class="login-input-group">
                <span class="login-input-label">Name</span>
                <input type="text" name="userName" value="${userName}" placeholder="Full Name">
            </div>
            <div class="login-input-group">
                <span class="login-input-label">Mail</span>
                <input type="email" name="userEmail" value="${userEmail}" placeholder="Email Address">
            </div>
            <div class="login-input-group">
                <span class="login-input-label">Phone</span>
                <input type="text" name="userPhone" value="${userPhone}" placeholder="Phone Number">
            </div>
            <div class="login-input-group">
                <span class="login-input-label">Pass</span>
                <input type="password" name="password" placeholder="Password">
            </div>
            <div class="login-input-group">
                <span class="login-input-label">Again</span>
                <input type="password" name="confirmPassword" placeholder="Confirm Password">
            </div>
            <button type="submit" class="login-btn">Register</button>
        </form>

        <p class="login-links">
            Already registered? <a href="${pageContext.request.contextPath}/login">Login here</a>
        </p>
        <p class="login-links login-links--nav">
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <span>|</span>
            <a href="${pageContext.request.contextPath}/appointment">Appointment</a>
            <span>|</span>
            <a href="${pageContext.request.contextPath}/login">Login</a>
        </p>
    </div>
</body>
</html>
