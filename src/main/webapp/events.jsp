<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/includes/header.jsp">
    <jsp:param name="pageTitle" value="Browse Events | Event Ticket Booking System" />
</jsp:include>

<section class="hero-banner">
    <div class="container hero-content">
        <h1>Discover & Book Top Live Events</h1>
        <p>Book tickets effortlessly for concerts, tech summits, stand-up comedy, sports, and hands-on workshops with instant e-tickets.</p>
        
        <!-- Search & Filter Form -->
        <form action="${pageContext.request.contextPath}/events" method="get" class="search-filter-bar">
            <div class="filter-group">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="text" name="search" placeholder="Search event title, venue, or keyword..." value="${searchKeyword != null ? searchKeyword : ''}">
            </div>

            <div class="filter-group">
                <i class="fa-solid fa-layer-group"></i>
                <select name="categoryId">
                    <option value="">All Categories</option>
                    <c:forEach var="cat" items="${categoriesList}">
                        <option value="${cat.id}" ${selectedCategory == cat.id ? 'selected' : ''}>${cat.name}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="filter-group">
                <i class="fa-solid fa-location-dot"></i>
                <select name="city">
                    <option value="">All Cities</option>
                    <c:forEach var="c" items="${citiesList}">
                        <option value="${c}" ${selectedCity == c ? 'selected' : ''}>${c}</option>
                    </c:forEach>
                </select>
            </div>

            <button type="submit" class="btn-search">
                <i class="fa-solid fa-filter"></i> Apply Filters
            </button>
            <a href="${pageContext.request.contextPath}/events" class="btn-reset">Reset</a>
        </form>
    </div>
</section>

<div class="container main-content-section">
    <div class="section-header">
        <h2><i class="fa-solid fa-calendar-check"></i> Upcoming Events</h2>
        <span class="badge-count">${eventsList.size()} Events Found</span>
    </div>

    <c:choose>
        <c:when test="${empty eventsList}">
            <div class="empty-state-box">
                <i class="fa-regular fa-calendar-xmark"></i>
                <h3>No Events Found</h3>
                <p>No events match your selected filters. Try searching with different keywords or reset filters.</p>
                <a href="${pageContext.request.contextPath}/events" class="btn-primary">View All Events</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="events-grid">
                <c:forEach var="event" items="${eventsList}">
                    <div class="event-card">
                        <div class="event-card-image">
                            <img src="${event.bannerUrl}" alt="${event.title}" onerror="this.src='https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?auto=format&fit=crop&w=600&q=80'">
                            <span class="category-tag">${event.categoryName}</span>
                            <span class="price-tag">&#8377; ${event.ticketPrice}</span>
                        </div>
                        <div class="event-card-body">
                            <h3 class="event-title">${event.title}</h3>
                            <div class="event-meta">
                                <p><i class="fa-regular fa-calendar"></i> ${event.eventDate} &nbsp;|&nbsp; <i class="fa-regular fa-clock"></i> ${event.eventTime}</p>
                                <p><i class="fa-solid fa-location-dot"></i> ${event.venue}, <strong>${event.city}</strong></p>
                            </div>
                            <div class="seats-indicator">
                                <c:choose>
                                    <c:when test="${event.availableSeats > 20}">
                                        <span class="seats-badge available"><i class="fa-solid fa-chair"></i> ${event.availableSeats} seats left</span>
                                    </c:when>
                                    <c:when test="${event.availableSeats > 0}">
                                        <span class="seats-badge fast-filling"><i class="fa-solid fa-fire"></i> Fast filling! (${event.availableSeats} left)</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="seats-badge sold-out"><i class="fa-solid fa-ban"></i> Sold Out</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="event-card-footer">
                                <a href="${pageContext.request.contextPath}/event-details?id=${event.id}" class="btn-outline">Details</a>
                                <c:if test="${event.availableSeats > 0}">
                                    <a href="${pageContext.request.contextPath}/book-ticket?eventId=${event.id}" class="btn-book">Book Now</a>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="/includes/footer.jsp" />
