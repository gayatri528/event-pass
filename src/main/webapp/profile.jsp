<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="User Profile | Event Ticket Booking System" />
</jsp:include>

<div class="container page-content">
    <div class="profile-layout">
        <div class="profile-card">
            <div class="profile-avatar">
                <i class="fa-solid fa-circle-user"></i>
            </div>
            <h2>${user.fullName}</h2>
            <p class="profile-email">${user.email}</p>
            <span class="role-badge">Verified User</span>
            <hr>
            <p><i class="fa-regular fa-clock"></i> Member since ${user.createdAt}</p>
        </div>

        <div class="profile-edit-card">
            <h3>Update Profile Information</h3>

            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">
                    <i class="fa-solid fa-circle-check"></i> ${successMessage}
                </div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger">
                    <i class="fa-solid fa-triangle-exclamation"></i> ${errorMessage}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/profile" method="post">
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="fullName" class="form-control" value="${user.fullName}" required>
                </div>

                <div class="form-group">
                    <label>Email Address (Read-only)</label>
                    <input type="email" class="form-control" value="${user.email}" readonly disabled>
                    <small class="text-muted">Email address is tied to your account login.</small>
                </div>

                <div class="form-group">
                    <label>Phone Number *</label>
                    <input type="tel" name="phone" class="form-control" value="${user.phone}" required pattern="[0-9]{10}">
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-primary">Save Changes</button>
                    <a href="${pageContext.request.contextPath}/my-bookings" class="btn-secondary">View My Bookings</a>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
