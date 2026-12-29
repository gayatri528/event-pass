<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="${event.title} | Event Details" />
</jsp:include>

<div class="container page-content">
    <a href="${pageContext.request.contextPath}/events" class="back-link"><i class="fa-solid fa-arrow-left"></i> Back to all events</a>

    <div class="event-details-layout">
        <div class="event-details-main">
            <div class="event-hero-image">
                <img src="${event.bannerUrl}" alt="${event.title}" onerror="this.src='https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?auto=format&fit=crop&w=1000&q=80'">
                <span class="category-pill">${event.categoryName}</span>
            </div>

            <h1 class="details-title">${event.title}</h1>

            <div class="details-chips">
                <div class="chip"><i class="fa-regular fa-calendar"></i> <strong>Date:</strong> ${event.eventDate}</div>
                <div class="chip"><i class="fa-regular fa-clock"></i> <strong>Time:</strong> ${event.eventTime}</div>
                <div class="chip"><i class="fa-solid fa-location-dot"></i> <strong>City:</strong> ${event.city}</div>
                <div class="chip"><i class="fa-solid fa-building"></i> <strong>Venue:</strong> ${event.venue}</div>
            </div>

            <div class="details-section">
                <h3>About This Event</h3>
                <p class="description-text">${event.description}</p>
            </div>

            <div class="details-section">
                <h3>Venue & Directions</h3>
                <p><i class="fa-solid fa-map-pin text-primary"></i> <strong>${event.venue}</strong>, ${event.city}</p>
                <div class="guidelines-card">
                    <h4>Important Event Guidelines</h4>
                    <ul>
                        <li>Please carry a printed or digital copy of the booking confirmation ticket.</li>
                        <li>Entry gates open 45 minutes prior to the scheduled event time.</li>
                        <li>Tickets are non-transferable and refundable subject to cancellation terms.</li>
                    </ul>
                </div>
            </div>
        </div>

        <div class="event-booking-sidebar">
            <div class="booking-sticky-card">
                <div class="price-header">
                    <span class="price-label">Ticket Price</span>
                    <span class="price-val">&#8377; ${event.ticketPrice} <small>/ person</small></span>
                </div>

                <div class="seat-status-box">
                    <p><strong>Available Capacity:</strong></p>
                    <div class="progress-bar-bg">
                        <div class="progress-fill" style="width: ${(event.availableSeats / event.totalSeats) * 100}%"></div>
                    </div>
                    <p class="seats-text">${event.availableSeats} of ${event.totalSeats} seats remaining</p>
                </div>

                <c:choose>
                    <c:when test="${event.availableSeats > 0}">
                        <a href="${pageContext.request.contextPath}/book-ticket?eventId=${event.id}" class="btn-primary btn-block btn-lg">
                            <i class="fa-solid fa-ticket"></i> Book Tickets Now
                        </a>
                    </c:when>
                    <c:otherwise>
                        <button class="btn-disabled btn-block btn-lg" disabled>
                            <i class="fa-solid fa-ban"></i> Tickets Sold Out
                        </button>
                    </c:otherwise>
                </c:choose>

                <div class="secure-badge">
                    <i class="fa-solid fa-shield-check"></i>
                    <span>Instant Digital Ticket with QR Code Verification</span>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
