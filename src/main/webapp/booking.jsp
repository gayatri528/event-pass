<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Book Ticket | Event Ticket Booking System" />
</jsp:include>

<div class="container page-content">
    <div class="booking-flow-card">
        <div class="booking-header">
            <h2><i class="fa-solid fa-ticket"></i> Reserve Your Event Tickets</h2>
            <p>Step 1 of 2: Select Quantity & Fill Attendee Details</p>
        </div>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                <i class="fa-solid fa-triangle-exclamation"></i> ${errorMessage}
            </div>
        </c:if>

        <div class="booking-summary-banner">
            <div class="event-mini-info">
                <h3>${event.title}</h3>
                <p><i class="fa-regular fa-calendar"></i> ${event.eventDate} at ${event.eventTime} &nbsp;|&nbsp; <i class="fa-solid fa-location-dot"></i> ${event.venue}, ${event.city}</p>
            </div>
            <div class="event-mini-price">
                <span>Unit Price</span>
                <strong>&#8377; <span id="unitPrice">${event.ticketPrice}</span></strong>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/book-ticket" method="post" id="bookingForm" onsubmit="return validateBookingForm();">
            <input type="hidden" name="eventId" value="${event.id}">

            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="quantity">Select Number of Tickets (Max: ${event.availableSeats > 10 ? 10 : event.availableSeats}) *</label>
                    <select name="quantity" id="quantity" class="form-control" onchange="updateTicketFields(); calculateTotal();">
                        <c:forEach var="q" begin="1" end="${event.availableSeats > 10 ? 10 : event.availableSeats}">
                            <option value="${q}">${q} Ticket${q > 1 ? 's' : ''}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label>Simulated Payment Mode *</label>
                    <select name="paymentMethod" class="form-control">
                        <option value="UPI / QR (Demo)">UPI / GooglePay / PhonePe (Simulated)</option>
                        <option value="Demo NetBanking">College Demo NetBanking (State Bank / HDFC)</option>
                        <option value="Demo Credit/Debit Card">Demo Debit / Credit Card</option>
                    </select>
                </div>
            </div>

            <!-- Dynamic Attendee Information Container -->
            <div class="attendees-container" id="attendeesContainer">
                <h4><i class="fa-solid fa-users"></i> Attendee Details</h4>
                <div class="attendee-card" id="attendee-1">
                    <h5>Attendee 1 (Primary Contact)</h5>
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label>Full Name *</label>
                            <input type="text" name="attendeeName_1" class="form-control" value="${sessionScope.currentUser.fullName}" required>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Email Address *</label>
                            <input type="email" name="attendeeEmail_1" class="form-control" value="${sessionScope.currentUser.email}" required>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Total Price Calculation Display -->
            <div class="price-calculation-card">
                <div class="calc-row">
                    <span>Ticket Quantity:</span>
                    <strong id="displayQty">1</strong>
                </div>
                <div class="calc-row">
                    <span>Ticket Price per Person:</span>
                    <span>&#8377; ${event.ticketPrice}</span>
                </div>
                <div class="calc-row">
                    <span>Convenience Fee / Taxes:</span>
                    <span>&#8377; 0.00 (Academic Project Waiver)</span>
                </div>
                <hr>
                <div class="calc-row total-row">
                    <span>Total Payable Amount:</span>
                    <strong class="total-amount">&#8377; <span id="totalAmount">${event.ticketPrice}</span></strong>
                </div>
            </div>

            <div class="booking-form-actions">
                <a href="${pageContext.request.contextPath}/event-details?id=${event.id}" class="btn-secondary">Cancel</a>
                <button type="submit" class="btn-primary btn-lg">
                    <i class="fa-solid fa-lock"></i> Confirm & Book Tickets (&#8377; <span id="btnTotal">${event.ticketPrice}</span>)
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    function calculateTotal() {
        const qty = parseInt(document.getElementById('quantity').value) || 1;
        const price = parseFloat(document.getElementById('unitPrice').innerText) || 0;
        const total = (qty * price).toFixed(2);

        document.getElementById('displayQty').innerText = qty;
        document.getElementById('totalAmount').innerText = total;
        document.getElementById('btnTotal').innerText = total;
    }

    function updateTicketFields() {
        const qty = parseInt(document.getElementById('quantity').value) || 1;
        const container = document.getElementById('attendeesContainer');
        
        let html = '<h4><i class="fa-solid fa-users"></i> Attendee Details</h4>';
        for (let i = 1; i <= qty; i++) {
            html += '<div class="attendee-card">';
            html += '<h5>Attendee ' + i + (i === 1 ? ' (Primary Contact)' : '') + '</h5>';
            html += '<div class="form-row">';
            html += '<div class="form-group col-md-6">';
            html += '<label>Full Name *</label>';
            html += '<input type="text" name="attendeeName_' + i + '" class="form-control" placeholder="Enter attendee ' + i + ' name" required>';
            html += '</div>';
            html += '<div class="form-group col-md-6">';
            html += '<label>Email Address *</label>';
            html += '<input type="email" name="attendeeEmail_' + i + '" class="form-control" placeholder="attendee' + i + '@example.com" required>';
            html += '</div>';
            html += '</div>';
            html += '</div>';
        }
        container.innerHTML = html;
    }
</script>

<jsp:include page="/includes/footer.jsp" />
