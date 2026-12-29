<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create New Event | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="form-container-card">
        <h2><i class="fa-solid fa-calendar-plus"></i> Add New Event</h2>
        <p>Publish an upcoming event with venue, date, pricing, and seating capacity.</p>

        <form action="${pageContext.request.contextPath}/admin/add-event" method="post">
            <div class="form-group">
                <label>Event Title *</label>
                <input type="text" name="title" class="form-control" placeholder="e.g. Mumbai Jazz & Indie Music Fest 2026" required>
            </div>

            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Category *</label>
                    <select name="categoryId" class="form-control" required>
                        <c:forEach var="c" items="${categoriesList}">
                            <option value="${c.id}">${c.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label>City *</label>
                    <input type="text" name="city" class="form-control" placeholder="e.g. Mumbai, Pune, Bangalore" required>
                </div>
            </div>

            <div class="form-group">
                <label>Venue Address *</label>
                <input type="text" name="venue" class="form-control" placeholder="e.g. Shanmukhananda Hall, Sion" required>
            </div>

            <div class="form-row">
                <div class="form-group col-md-4">
                    <label>Event Date *</label>
                    <input type="date" name="eventDate" class="form-control" required>
                </div>
                <div class="form-group col-md-4">
                    <label>Event Time (24h) *</label>
                    <input type="time" name="eventTime" class="form-control" required>
                </div>
                <div class="form-group col-md-4">
                    <label>Status *</label>
                    <select name="status" class="form-control">
                        <option value="UPCOMING">UPCOMING</option>
                        <option value="COMPLETED">COMPLETED</option>
                        <option value="CANCELLED">CANCELLED</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Ticket Price (INR &#8377;) *</label>
                    <input type="number" step="0.01" name="ticketPrice" class="form-control" placeholder="e.g. 750.00" required>
                </div>
                <div class="form-group col-md-6">
                    <label>Total Seating Capacity *</label>
                    <input type="number" name="totalSeats" class="form-control" placeholder="e.g. 350" required>
                </div>
            </div>

            <div class="form-group">
                <label>Banner Image URL</label>
                <input type="url" name="bannerUrl" class="form-control" placeholder="https://images.unsplash.com/photo-..." value="https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1000&q=80">
            </div>

            <div class="form-group">
                <label>Event Description *</label>
                <textarea name="description" rows="4" class="form-control" placeholder="Detailed schedule, artists, guidelines..." required></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-primary"><i class="fa-solid fa-check"></i> Create Event</button>
                <a href="${pageContext.request.contextPath}/admin/events" class="btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>
