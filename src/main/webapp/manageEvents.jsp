<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Events | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="dashboard-header">
        <div>
            <h1><i class="fa-solid fa-calendar-days"></i> Manage Events</h1>
            <p>Add, edit, view capacity, and configure all live event schedules</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/add-event" class="btn-primary">
            <i class="fa-solid fa-plus"></i> Add New Event
        </a>
    </div>

    <div class="admin-table-card">
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Event Title</th>
                    <th>Category</th>
                    <th>Venue & City</th>
                    <th>Date & Time</th>
                    <th>Price</th>
                    <th>Capacity / Seats</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="e" items="${eventsList}">
                    <tr>
                        <td>#${e.id}</td>
                        <td><strong>${e.title}</strong></td>
                        <td><span class="category-pill-sm">${e.categoryName}</span></td>
                        <td>${e.venue}, <strong>${e.city}</strong></td>
                        <td>${e.eventDate} <br><small>${e.eventTime}</small></td>
                        <td>&#8377; ${e.ticketPrice}</td>
                        <td>
                            <strong>${e.availableSeats}</strong> / ${e.totalSeats} seats
                            <div class="mini-progress-bar">
                                <div class="fill" style="width: ${(e.availableSeats / e.totalSeats) * 100}%"></div>
                            </div>
                        </td>
                        <td><span class="badge-status ${e.status == 'UPCOMING' ? 'confirmed' : 'cancelled'}">${e.status}</span></td>
                        <td class="actions-cell">
                            <a href="${pageContext.request.contextPath}/admin/edit-event?id=${e.id}" class="btn-sm btn-outline">
                                <i class="fa-solid fa-pen-to-square"></i> Edit
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/delete-event?id=${e.id}" class="btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this event?');">
                                <i class="fa-solid fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
