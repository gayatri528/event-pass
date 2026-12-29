<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital E-Ticket - ${booking.bookingNumber}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @media print {
            body * { visibility: hidden; }
            .ticket-printable, .ticket-printable * { visibility: visible; }
            .ticket-printable { position: absolute; left: 0; top: 0; width: 100%; }
            .no-print { display: none !important; }
        }
    </style>
</head>
<body class="ticket-page-bg">

    <div class="ticket-page-controls no-print">
        <a href="${pageContext.request.contextPath}/my-bookings" class="btn-secondary">
            <i class="fa-solid fa-arrow-left"></i> Back to My Bookings
        </a>
        <button onclick="window.print()" class="btn-primary">
            <i class="fa-solid fa-print"></i> Print / Download PDF
        </button>
    </div>

    <div class="container ticket-wrapper ticket-printable">
        <div class="digital-ticket">
            <!-- Left Main Ticket Section -->
            <div class="ticket-main">
                <div class="ticket-header">
                    <div class="ticket-brand">
                        <i class="fa-solid fa-ticket"></i>
                        <span>Event<strong>Pass</strong> Digital Ticket</span>
                    </div>
                    <span class="ticket-status-tag ${booking.bookingStatus == 'CONFIRMED' ? 'tag-confirmed' : 'tag-cancelled'}">
                        ${booking.bookingStatus}
                    </span>
                </div>

                <h1 class="ticket-event-name">${booking.eventTitle}</h1>

                <div class="ticket-details-grid">
                    <div class="item">
                        <span class="lbl">Date</span>
                        <span class="val"><i class="fa-regular fa-calendar"></i> ${booking.eventDate}</span>
                    </div>
                    <div class="item">
                        <span class="lbl">Time</span>
                        <span class="val"><i class="fa-regular fa-clock"></i> ${booking.eventTime}</span>
                    </div>
                    <div class="item">
                        <span class="lbl">City</span>
                        <span class="val"><i class="fa-solid fa-city"></i> ${booking.city}</span>
                    </div>
                    <div class="item">
                        <span class="lbl">Venue</span>
                        <span class="val"><i class="fa-solid fa-location-dot"></i> ${booking.venue}</span>
                    </div>
                    <div class="item">
                        <span class="lbl">Primary Attendee</span>
                        <span class="val">${booking.userFullName}</span>
                    </div>
                    <div class="item">
                        <span class="lbl">Quantity</span>
                        <span class="val">${booking.quantity} Ticket(s)</span>
                    </div>
                </div>

                <!-- Individual ticket / seat breakdown -->
                <div class="attendee-seat-list">
                    <h4>Assigned Seats & Ticket Codes</h4>
                    <c:forEach var="d" items="${booking.details}">
                        <div class="seat-badge-row">
                            <span class="t-num"><strong>${d.ticketNumber}</strong></span>
                            <span class="t-name">${d.attendeeName}</span>
                            <span class="t-seat">${d.seatType}</span>
                        </div>
                    </c:forEach>
                </div>

                <div class="ticket-footer-terms">
                    <p><i class="fa-solid fa-circle-info"></i> Please present this barcode/QR at the venue gate for digital admission. Valid government photo ID is mandatory.</p>
                </div>
            </div>

            <!-- Perforated Cut Stub / QR Section -->
            <div class="ticket-stub">
                <div class="cut-indicator"></div>
                <div class="stub-content">
                    <div class="qr-mock-box">
                        <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=VALID_TICKET_${booking.bookingNumber}" alt="QR Code" width="130" height="130">
                        <small>Scan for Entry</small>
                    </div>

                    <div class="stub-meta">
                        <p class="lbl">BOOKING REF</p>
                        <p class="val-mono">${booking.bookingNumber}</p>
                    </div>

                    <div class="stub-meta">
                        <p class="lbl">TOTAL PAID</p>
                        <p class="val-bold">&#8377; ${booking.totalAmount}</p>
                    </div>

                    <div class="barcode-mock">
                        <div class="barcode-lines">||| | |||| | ||| || |||| | || |||</div>
                        <span class="barcode-text">${booking.bookingNumber}</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
