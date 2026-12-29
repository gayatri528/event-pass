<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administrator Login | Event Ticket Booking System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<div class="container auth-container" style="padding-top: 80px;">
    <div class="auth-card admin-card-border">
        <div class="auth-header">
            <i class="fa-solid fa-shield-halved brand-icon text-danger"></i>
            <h2>Admin Control Panel</h2>
            <p>Secure administrative access for system managers</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                <i class="fa-solid fa-triangle-exclamation"></i> ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/login" method="post" class="auth-form">
            <div class="form-group">
                <label for="username"><i class="fa-solid fa-user-shield"></i> Username</label>
                <input type="text" id="username" name="username" class="form-control" placeholder="Admin username (default: admin)" required autofocus>
            </div>

            <div class="form-group">
                <label for="password"><i class="fa-solid fa-key"></i> Password</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="•••••••• (default: admin123)" required>
            </div>

            <button type="submit" class="btn-primary btn-block btn-lg btn-admin">
                <i class="fa-solid fa-lock-open"></i> Authenticate Administrator
            </button>
        </form>

        <div class="auth-footer">
            <a href="${pageContext.request.contextPath}/events"><i class="fa-solid fa-arrow-left"></i> Return to Public Site</a>
        </div>
    </div>
</div>

</body>
</html>
