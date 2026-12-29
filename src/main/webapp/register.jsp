<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Register Account | Event Ticket Booking System" />
</jsp:include>

<div class="container auth-container">
    <div class="auth-card">
        <div class="auth-header">
            <i class="fa-solid fa-user-plus brand-icon"></i>
            <h2>Create New Account</h2>
            <p>Join EventPass to book live event tickets with instant confirmations</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                <i class="fa-solid fa-triangle-exclamation"></i> ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post" class="auth-form" onsubmit="return validateRegisterForm();">
            <div class="form-group">
                <label for="fullName"><i class="fa-regular fa-user"></i> Full Name *</label>
                <input type="text" id="fullName" name="fullName" class="form-control" placeholder="e.g. Rahul Sharma" required>
            </div>

            <div class="form-group">
                <label for="email"><i class="fa-regular fa-envelope"></i> Email Address *</label>
                <input type="email" id="email" name="email" class="form-control" placeholder="name@example.com" required>
            </div>

            <div class="form-group">
                <label for="phone"><i class="fa-solid fa-phone"></i> Mobile Phone Number *</label>
                <input type="tel" id="phone" name="phone" class="form-control" placeholder="10-digit mobile number" required pattern="[0-9]{10}">
            </div>

            <div class="form-group">
                <label for="password"><i class="fa-solid fa-lock"></i> Password *</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="At least 6 characters" minlength="6" required>
            </div>

            <div class="form-group">
                <label for="confirmPassword"><i class="fa-solid fa-lock"></i> Confirm Password *</label>
                <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" placeholder="Re-type password" required>
            </div>

            <button type="submit" class="btn-primary btn-block btn-lg">
                <i class="fa-solid fa-user-check"></i> Register Account
            </button>
        </form>

        <div class="auth-footer">
            <p>Already registered? <a href="${pageContext.request.contextPath}/login">Login to your account</a></p>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
