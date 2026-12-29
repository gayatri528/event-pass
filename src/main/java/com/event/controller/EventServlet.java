package com.event.controller;

import com.event.dao.CategoryDAO;
import com.event.dao.EventDAO;
import com.event.model.Category;
import com.event.model.Event;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Controller serving public event browsing, multi-criteria filtering, and event details.
 */
@WebServlet({"/events", "/event-details"})
public class EventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        eventDAO = new EventDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String servletPath = request.getServletPath();

        if ("/event-details".equals(servletPath)) {
            handleEventDetails(request, response);
        } else {
            handleEventListing(request, response);
        }
    }

    private void handleEventListing(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("search");
        String categoryParam = request.getParameter("categoryId");
        String city = request.getParameter("city");
        String dateStr = request.getParameter("date");

        Integer categoryId = null;
        if (categoryParam != null && !categoryParam.trim().isEmpty()) {
            try {
                categoryId = Integer.parseInt(categoryParam.trim());
            } catch (NumberFormatException ignored) {}
        }

        List<Event> events;
        if (keyword != null || categoryId != null || (city != null && !city.equals("All")) || dateStr != null) {
            events = eventDAO.searchAndFilterEvents(keyword, categoryId, city, dateStr);
        } else {
            events = eventDAO.getAllUpcomingEvents();
        }

        List<Category> categories = categoryDAO.getAllCategories();
        List<String> cities = eventDAO.getAllDistinctCities();

        request.setAttribute("eventsList", events);
        request.setAttribute("categoriesList", categories);
        request.setAttribute("citiesList", cities);
        request.setAttribute("selectedCategory", categoryId);
        request.setAttribute("selectedCity", city);
        request.setAttribute("searchKeyword", keyword);
        request.setAttribute("selectedDate", dateStr);

        request.getRequestDispatcher("/events.jsp").forward(request, response);
    }

    private void handleEventDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }

        try {
            int eventId = Integer.parseInt(idParam);
            Event event = eventDAO.getEventById(eventId);
            if (event == null) {
                response.sendRedirect(request.getContextPath() + "/events");
                return;
            }
            request.setAttribute("event", event);
            request.getRequestDispatcher("/eventDetails.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }
}
