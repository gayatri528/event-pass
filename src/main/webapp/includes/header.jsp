<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.pageTitle != null ? param.pageTitle : 'Event Ticket Booking System - TY B.Sc. IT'}</title>
    <!-- Modern Clean CSS for College Advanced Java Project -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header class="main-header">
        <div class="container nav-wrapper">
            <a href="${pageContext.request.contextPath}/events" class="brand-logo">
                <i class="fa-solid fa-ticket"></i>
                <span>Event<strong>Pass</strong></span>
            </a>

            <nav class="nav-links">
                <a href="${pageContext.request.contextPath}/events" class="nav-item">
                    <i class="fa-solid fa-compass"></i> Explore Events
                </a>

                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <a href="${pageContext.request.contextPath}/my-bookings" class="nav-item">
                            <i class="fa-solid fa-receipt"></i> My Bookings
                        </a>
                        <a href="${pageContext.request.contextPath}/profile" class="nav-item">
                            <i class="fa-solid fa-user-circle"></i> ${sessionScope.currentUser.fullName}
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" class="nav-btn btn-secondary">
                            <i class="fa-solid fa-right-from-bracket"></i> Logout
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="nav-item">
                            <i class="fa-solid fa-right-to-bracket"></i> Login
                        </a>
                        <a href="${pageContext.request.contextPath}/register" class="nav-btn btn-primary">
                            <i class="fa-solid fa-user-plus"></i> Register
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/login" class="nav-item admin-link">
                            <i class="fa-solid fa-shield-halved"></i> Admin Portal
                        </a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </div>
    </header>

    <main class="main-container">
