<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registered Users | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="dashboard-header">
        <div>
            <h1><i class="fa-solid fa-users"></i> Registered Users</h1>
            <p>Database of all registered customers with account creation dates</p>
        </div>
        <span class="badge-count">${usersList.size()} Registered Users</span>
    </div>

    <div class="admin-table-card">
        <table class="data-table">
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Full Name</th>
                    <th>Email Address</th>
                    <th>Phone</th>
                    <th>Registered At</th>
                    <th>Role</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${usersList}">
                    <tr>
                        <td>#${u.id}</td>
                        <td><strong>${u.fullName}</strong></td>
                        <td><i class="fa-regular fa-envelope"></i> ${u.email}</td>
                        <td><i class="fa-solid fa-phone"></i> ${u.phone}</td>
                        <td>${u.createdAt}</td>
                        <td><span class="category-pill-sm">USER</span></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
