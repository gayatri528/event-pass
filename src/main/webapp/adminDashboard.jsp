<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Event Ticket Booking System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="dashboard-header">
        <div>
            <h1><i class="fa-solid fa-gauge-high"></i> Administrative Dashboard</h1>
            <p>Welcome, <strong>${sessionScope.currentAdmin.fullName}</strong>. Live system metrics and management overview.</p>
        </div>
        <div class="quick-admin-actions">
            <a href="${pageContext.request.contextPath}/admin/add-event" class="btn-primary">
                <i class="fa-solid fa-plus-circle"></i> Create New Event
            </a>
            <a href="${pageContext.request.contextPath}/admin/categories" class="btn-secondary">
                <i class="fa-solid fa-tags"></i> Manage Categories
            </a>
        </div>
    </div>

    <!-- KPI Metric Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon bg-blue"><i class="fa-solid fa-calendar-star"></i></div>
            <div class="stat-info">
                <span class="stat-label">Total Events</span>
                <span class="stat-number">${totalEvents}</span>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon bg-green"><i class="fa-solid fa-users"></i></div>
            <div class="stat-info">
                <span class="stat-label">Registered Users</span>
                <span class="stat-number">${totalUsers}</span>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon bg-purple"><i class="fa-solid fa-ticket"></i></div>
            <div class="stat-info">
                <span class="stat-label">Tickets Sold</span>
                <span class="stat-number">${totalTicketsSold}</span>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon bg-orange"><i class="fa-solid fa-indian-rupee-sign"></i></div>
            <div class="stat-info">
                <span class="stat-label">Total Revenue</span>
                <span class="stat-number">&#8377; ${totalRevenue}</span>
            </div>
        </div>
    </div>

    <!-- Recent Bookings Table -->
    <div class="admin-table-card">
        <div class="card-header-flex">
            <h3><i class="fa-solid fa-clock-rotate-left"></i> Recent Customer Bookings</h3>
            <a href="${pageContext.request.contextPath}/admin/bookings" class="btn-sm btn-outline">View All Bookings</a>
        </div>

        <table class="data-table">
            <thead>
                <tr>
                    <th>Booking ID</th>
                    <th>Customer Name</th>
                    <th>Event</th>
                    <th>Date</th>
                    <th>Qty</th>
                    <th>Total</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="b" items="${recentBookings}">
                    <tr>
                        <td><strong>${b.bookingNumber}</strong></td>
                        <td>${b.userFullName}</td>
                        <td>${b.eventTitle}</td>
                        <td>${b.eventDate}</td>
                        <td>${b.quantity}</td>
                        <td>&#8377; ${b.totalAmount}</td>
                        <td>
                            <span class="badge-status ${b.bookingStatus == 'CONFIRMED' ? 'confirmed' : 'cancelled'}">
                                ${b.bookingStatus}
                            </span>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
