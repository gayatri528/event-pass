package com.event.controller;

import com.event.dao.CategoryDAO;
import com.event.model.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * Controller handling Event Categories administration.
 */
@WebServlet({"/admin/categories", "/admin/add-category", "/admin/edit-category", "/admin/delete-category"})
public class AdminCategoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String path = request.getServletPath();
        if ("/admin/delete-category".equals(path)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                categoryDAO.deleteCategory(id);
            } catch (Exception ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/categories?msg=deleted");
            return;
        }

        List<Category> categories = categoryDAO.getAllCategories();
        request.setAttribute("categoriesList", categories);
        request.getRequestDispatcher("/manageCategories.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String idParam = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");

        Category category = new Category();
        category.setName(name != null ? name.trim() : "");
        category.setDescription(description != null ? description.trim() : "");

        if (idParam != null && !idParam.trim().isEmpty()) {
            category.setId(Integer.parseInt(idParam));
            categoryDAO.updateCategory(category);
        } else {
            categoryDAO.addCategory(category);
        }

        response.sendRedirect(request.getContextPath() + "/admin/categories?msg=saved");
    }

    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("currentAdmin") != null;
    }
}
