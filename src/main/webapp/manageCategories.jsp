<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Categories | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="admin-body">

<jsp:include page="/includes/adminNavbar.jsp" />

<div class="container admin-dashboard-content">
    <div class="dashboard-header">
        <div>
            <h1><i class="fa-solid fa-tags"></i> Event Categories</h1>
            <p>Organize events into distinct categories (Music, Tech, Sports, Drama, etc.)</p>
        </div>
    </div>

    <div class="two-column-layout">
        <!-- Add Category Form -->
        <div class="form-container-card">
            <h3>Add New Category</h3>
            <form action="${pageContext.request.contextPath}/admin/add-category" method="post">
                <div class="form-group">
                    <label>Category Name *</label>
                    <input type="text" name="name" class="form-control" placeholder="e.g. Comedy & Improv" required>
                </div>
                <div class="form-group">
                    <label>Description</label>
                    <textarea name="description" rows="3" class="form-control" placeholder="Brief explanation of category..."></textarea>
                </div>
                <button type="submit" class="btn-primary btn-block">Add Category</button>
            </form>
        </div>

        <!-- Category Table -->
        <div class="admin-table-card">
            <h3>Existing Categories</h3>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Events</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="cat" items="${categoriesList}">
                        <tr>
                            <td>#${cat.id}</td>
                            <td><strong>${cat.name}</strong></td>
                            <td>${cat.description}</td>
                            <td><span class="badge-count">${cat.eventCount}</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/delete-category?id=${cat.id}" class="btn-sm btn-danger" onclick="return confirm('Delete this category?');">
                                    <i class="fa-solid fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
