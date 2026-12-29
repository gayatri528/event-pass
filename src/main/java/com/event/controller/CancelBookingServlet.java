package com.event.controller;

import com.event.dao.BookingDAO;
import com.event.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Controller handling user-initiated booking cancellation with seat restoration.
 */
@WebServlet("/cancel-booking")
public class CancelBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            boolean cancelled = bookingDAO.cancelBookingWithTransaction(bookingId, currentUser.getId());

            if (cancelled) {
                request.getSession().setAttribute("successMessage", "Booking cancelled successfully. Seats have been restored.");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to cancel booking. It may already be cancelled.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid booking identifier.");
        }

        response.sendRedirect(request.getContextPath() + "/my-bookings");
    }
}
