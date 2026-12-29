<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Bookings | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="dashboard-header">
        <div>
            <h1><i class="fa-solid fa-receipt"></i> Customer Bookings & Reservations</h1>
            <p>Search, audit, and inspect all ticket transactions</p>
        </div>
        <!-- Search filter -->
        <form action="${pageContext.request.contextPath}/admin/bookings" method="get" class="admin-search-form">
            <input type="text" name="search" placeholder="Search by Booking ID, customer or event..." value="${searchKeyword != null ? searchKeyword : ''}">
            <button type="submit" class="btn-primary"><i class="fa-solid fa-magnifying-glass"></i></button>
        </form>
    </div>

    <div class="admin-table-card">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Booking Number</th>
                    <th>Customer Name & Contact</th>
                    <th>Event Title</th>
                    <th>Date & Venue</th>
                    <th>Qty</th>
                    <th>Total (&#8377;)</th>
                    <th>Payment Method</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="b" items="${bookingsList}">
                    <tr>
                        <td>
                            <strong>${b.bookingNumber}</strong><br>
                            <small class="text-muted">${b.bookingDate}</small>
                        </td>
                        <td>
                            <strong>${b.userFullName}</strong><br>
                            <small><i class="fa-regular fa-envelope"></i> ${b.userEmail} | <i class="fa-solid fa-phone"></i> ${b.userPhone}</small>
                        </td>
                        <td>${b.eventTitle}</td>
                        <td>${b.eventDate} <br><small>${b.venue}, ${b.city}</small></td>
                        <td>${b.quantity}</td>
                        <td><strong>&#8377; ${b.totalAmount}</strong></td>
                        <td>${b.paymentMethod}</td>
                        <td><span class="badge-status ${b.bookingStatus == 'CONFIRMED' ? 'confirmed' : 'cancelled'}">${b.bookingStatus}</span></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
