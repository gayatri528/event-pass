<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="My Bookings | Event Ticket Booking System" />
</jsp:include>

<div class="container page-content">
    <div class="section-header">
        <h2><i class="fa-solid fa-receipt"></i> My Booking History</h2>
        <a href="${pageContext.request.contextPath}/events" class="btn-secondary">
            <i class="fa-solid fa-plus"></i> Book Another Event
        </a>
    </div>

    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success">
            <i class="fa-solid fa-circle-check"></i> ${sessionScope.successMessage}
        </div>
        <c:remove var="successMessage" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger">
            <i class="fa-solid fa-triangle-exclamation"></i> ${sessionScope.errorMessage}
        </div>
        <c:remove var="errorMessage" scope="session" />
    </c:if>

    <c:choose>
        <c:when test="${empty bookingsList}">
            <div class="empty-state-box">
                <i class="fa-solid fa-ticket-simple"></i>
                <h3>No Bookings Found</h3>
                <p>You haven't reserved any tickets yet. Browse exciting live events and book your seats now.</p>
                <a href="${pageContext.request.contextPath}/events" class="btn-primary">Browse Events</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="bookings-table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Event Details</th>
                            <th>Date & Time</th>
                            <th>Seats</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                            <th>Actions</th>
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
                                    <strong>${b.eventTitle}</strong><br>
                                    <small><i class="fa-solid fa-location-dot"></i> ${b.venue}, ${b.city}</small>
                                </td>
                                <td>
                                    ${b.eventDate}<br>
                                    <small>${b.eventTime}</small>
                                </td>
                                <td>${b.quantity} Ticket${b.quantity > 1 ? 's' : ''}</td>
                                <td><strong>&#8377; ${b.totalAmount}</strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${b.bookingStatus == 'CONFIRMED'}">
                                            <span class="badge-status confirmed">Confirmed</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-status cancelled">Cancelled</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/view-ticket?bookingNumber=${b.bookingNumber}" class="btn-sm btn-outline">
                                        <i class="fa-solid fa-ticket"></i> E-Ticket
                                    </a>
                                    <c:if test="${b.bookingStatus == 'CONFIRMED'}">
                                        <form action="${pageContext.request.contextPath}/cancel-booking" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to cancel booking ${b.bookingNumber}? Your seats will be restored.');">
                                            <input type="hidden" name="bookingId" value="${b.id}">
                                            <button type="submit" class="btn-sm btn-danger">
                                                <i class="fa-solid fa-ban"></i> Cancel
                                            </button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="/includes/footer.jsp" />
