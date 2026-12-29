<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Booking Confirmed | Event Ticket Booking System" />
</jsp:include>

<div class="container page-content">
    <div class="confirmation-card">
        <div class="success-icon-badge">
            <i class="fa-solid fa-circle-check"></i>
        </div>
        <h1>Booking Confirmed!</h1>
        <p class="subtitle">Thank you for booking with EventPass. Your tickets have been reserved successfully.</p>

        <div class="booking-id-pill">
            <span>Unique Booking Reference ID:</span>
            <strong>${booking.bookingNumber}</strong>
        </div>

        <div class="confirmation-summary-grid">
            <div class="summary-item">
                <span class="label">Event</span>
                <span class="value">${booking.eventTitle}</span>
            </div>
            <div class="summary-item">
                <span class="label">Date & Time</span>
                <span class="value">${booking.eventDate} at ${booking.eventTime}</span>
            </div>
            <div class="summary-item">
                <span class="label">Venue & City</span>
                <span class="value">${booking.venue}, ${booking.city}</span>
            </div>
            <div class="summary-item">
                <span class="label">Booked By</span>
                <span class="value">${booking.userFullName} (${booking.userEmail})</span>
            </div>
            <div class="summary-item">
                <span class="label">Tickets Reserved</span>
                <span class="value">${booking.quantity} Ticket${booking.quantity > 1 ? 's' : ''}</span>
            </div>
            <div class="summary-item">
                <span class="label">Total Paid (Demo)</span>
                <span class="value text-success">&#8377; ${booking.totalAmount}</span>
            </div>
            <div class="summary-item">
                <span class="label">Payment Mode</span>
                <span class="value">${booking.paymentMethod}</span>
            </div>
            <div class="summary-item">
                <span class="label">Booking Status</span>
                <span class="badge-status confirmed">${booking.bookingStatus}</span>
            </div>
        </div>

        <div class="confirmation-actions">
            <a href="${pageContext.request.contextPath}/view-ticket?bookingNumber=${booking.bookingNumber}" class="btn-primary btn-lg">
                <i class="fa-solid fa-qrcode"></i> View & Print Digital Ticket
            </a>
            <a href="${pageContext.request.contextPath}/my-bookings" class="btn-secondary btn-lg">
                <i class="fa-solid fa-list-check"></i> View My Bookings
            </a>
            <a href="${pageContext.request.contextPath}/events" class="btn-outline">
                <i class="fa-solid fa-compass"></i> Discover More Events
            </a>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
