package com.event.controller;

import com.event.dao.BookingDAO;
import com.event.dao.EventDAO;
import com.event.dao.UserDAO;
import com.event.model.Booking;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * Controller displaying administrator statistics, KPI cards, and recent bookings.
 */
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO;
    private UserDAO userDAO;
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        eventDAO = new EventDAO();
        userDAO = new UserDAO();
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        int totalEvents = eventDAO.getTotalEventsCount();
        int totalUsers = userDAO.getTotalUsersCount();
        int totalBookings = bookingDAO.getTotalBookingsCount();
        int totalTicketsSold = bookingDAO.getTotalTicketsSoldCount();
        double totalRevenue = bookingDAO.getTotalRevenue();

        List<Booking> recentBookings = bookingDAO.getAllBookingsForAdmin(null);
        if (recentBookings.size() > 5) {
            recentBookings = recentBookings.subList(0, 5);
        }

        request.setAttribute("totalEvents", totalEvents);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalBookings", totalBookings);
        request.setAttribute("totalTicketsSold", totalTicketsSold);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentBookings", recentBookings);

        request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }
}
