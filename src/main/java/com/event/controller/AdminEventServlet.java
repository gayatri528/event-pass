package com.event.controller;

import com.event.dao.CategoryDAO;
import com.event.dao.EventDAO;
import com.event.model.Event;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

/**
 * Controller handling Admin Event Management: Add, Edit, Delete, and List.
 */
@WebServlet({"/admin/events", "/admin/add-event", "/admin/edit-event", "/admin/delete-event"})
public class AdminEventServlet extends HttpServlet {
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
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String path = request.getServletPath();
        switch (path) {
            case "/admin/events":
                listEvents(request, response);
                break;
            case "/admin/add-event":
                showAddForm(request, response);
                break;
            case "/admin/edit-event":
                showEditForm(request, response);
                break;
            case "/admin/delete-event":
                deleteEvent(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/events");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String path = request.getServletPath();
        request.setCharacterEncoding("UTF-8");

        if ("/admin/add-event".equals(path)) {
            saveEvent(request, response, false);
        } else if ("/admin/edit-event".equals(path)) {
            saveEvent(request, response, true);
        }
    }

    private void listEvents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Event> events = eventDAO.getAllEventsForAdmin();
        request.setAttribute("eventsList", events);
        request.getRequestDispatcher("/manageEvents.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("categoriesList", categoryDAO.getAllCategories());
        request.getRequestDispatcher("/addEvent.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Event event = eventDAO.getEventById(id);
        request.setAttribute("event", event);
        request.setAttribute("categoriesList", categoryDAO.getAllCategories());
        request.getRequestDispatcher("/editEvent.jsp").forward(request, response);
    }

    private void saveEvent(HttpServletRequest request, HttpServletResponse response, boolean isEdit)
            throws ServletException, IOException {
        try {
            Event event = new Event();
            if (isEdit) {
                event.setId(Integer.parseInt(request.getParameter("id")));
            }
            event.setTitle(request.getParameter("title").trim());
            event.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
            event.setDescription(request.getParameter("description").trim());
            event.setVenue(request.getParameter("venue").trim());
            event.setCity(request.getParameter("city").trim());
            event.setEventDate(Date.valueOf(request.getParameter("eventDate")));
            
            String timeStr = request.getParameter("eventTime");
            if (timeStr.length() == 5) timeStr += ":00";
            event.setEventTime(Time.valueOf(timeStr));

            event.setTicketPrice(Double.parseDouble(request.getParameter("ticketPrice")));
            event.setTotalSeats(Integer.parseInt(request.getParameter("totalSeats")));
            event.setBannerUrl(request.getParameter("bannerUrl").trim());
            event.setStatus(request.getParameter("status"));

            boolean success = isEdit ? eventDAO.updateEvent(event) : eventDAO.addEvent(event);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/admin/events?msg=" + (isEdit ? "updated" : "added"));
            } else {
                request.setAttribute("errorMessage", "Error saving event details.");
                request.setAttribute("categoriesList", categoryDAO.getAllCategories());
                request.getRequestDispatcher(isEdit ? "/editEvent.jsp" : "/addEvent.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/events?error=1");
        }
    }

    private void deleteEvent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            eventDAO.deleteEvent(id);
        } catch (Exception ignored) {}
        response.sendRedirect(request.getContextPath() + "/admin/events?msg=deleted");
    }

    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("currentAdmin") != null;
    }
}
