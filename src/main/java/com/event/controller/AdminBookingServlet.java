package com.event.controller;

import com.event.dao.BookingDAO;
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
 * Controller providing administrative oversight of all bookings and ticket reservations.
 */
@WebServlet("/admin/bookings")
public class AdminBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookingDAO bookingDAO;

    @Override
    public void init() {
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

        String search = request.getParameter("search");
        List<Booking> bookings = bookingDAO.getAllBookingsForAdmin(search);

        request.setAttribute("bookingsList", bookings);
        request.setAttribute("searchKeyword", search);
        request.getRequestDispatcher("/manageBookings.jsp").forward(request, response);
    }
}
