<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<div class="admin-topbar">
    <div class="container admin-nav-flex">
        <div class="admin-brand">
            <i class="fa-solid fa-gear"></i>
            <span>Admin Console: <strong>EventPass</strong></span>
        </div>
        <div class="admin-links">
            <a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fa-solid fa-chart-line"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/events"><i class="fa-solid fa-calendar-days"></i> Events</a>
            <a href="${pageContext.request.contextPath}/admin/categories"><i class="fa-solid fa-tags"></i> Categories</a>
            <a href="${pageContext.request.contextPath}/admin/bookings"><i class="fa-solid fa-receipt"></i> Bookings</a>
            <a href="${pageContext.request.contextPath}/admin/users"><i class="fa-solid fa-users"></i> Users</a>
            <a href="${pageContext.request.contextPath}/events" target="_blank"><i class="fa-solid fa-external-link"></i> Live Site</a>
            <a href="${pageContext.request.contextPath}/admin/logout" class="admin-logout-btn"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </div>
</div>
