<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Event #${event.id} | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="form-container-card">
        <h2><i class="fa-solid fa-pen-to-square"></i> Edit Event #${event.id}</h2>
        <p>Update event details, timing, venue, and status.</p>

        <form action="${pageContext.request.contextPath}/admin/edit-event" method="post">
            <input type="hidden" name="id" value="${event.id}">

            <div class="form-group">
                <label>Event Title *</label>
                <input type="text" name="title" class="form-control" value="${event.title}" required>
            </div>

            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Category *</label>
                    <select name="categoryId" class="form-control" required>
                        <c:forEach var="c" items="${categoriesList}">
                            <option value="${c.id}" ${event.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label>City *</label>
                    <input type="text" name="city" class="form-control" value="${event.city}" required>
                </div>
            </div>

            <div class="form-group">
                <label>Venue Address *</label>
                <input type="text" name="venue" class="form-control" value="${event.venue}" required>
            </div>

            <div class="form-row">
                <div class="form-group col-md-4">
                    <label>Event Date *</label>
                    <input type="date" name="eventDate" class="form-control" value="${event.eventDate}" required>
                </div>
                <div class="form-group col-md-4">
                    <label>Event Time (24h) *</label>
                    <input type="time" name="eventTime" class="form-control" value="${event.eventTime}" required>
                </div>
                <div class="form-group col-md-4">
                    <label>Status *</label>
                    <select name="status" class="form-control">
                        <option value="UPCOMING" ${event.status == 'UPCOMING' ? 'selected' : ''}>UPCOMING</option>
                        <option value="COMPLETED" ${event.status == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                        <option value="CANCELLED" ${event.status == 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group col-md-6">
                    <label>Ticket Price (INR &#8377;) *</label>
                    <input type="number" step="0.01" name="ticketPrice" class="form-control" value="${event.ticketPrice}" required>
                </div>
                <div class="form-group col-md-6">
                    <label>Total Seats Capacity *</label>
                    <input type="number" name="totalSeats" class="form-control" value="${event.totalSeats}" required>
                </div>
            </div>

            <div class="form-group">
                <label>Banner Image URL</label>
                <input type="url" name="bannerUrl" class="form-control" value="${event.bannerUrl}">
            </div>

            <div class="form-group">
                <label>Event Description *</label>
                <textarea name="description" rows="4" class="form-control" required>${event.description}</textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-primary"><i class="fa-solid fa-save"></i> Update Event</button>
                <a href="${pageContext.request.contextPath}/admin/events" class="btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>
