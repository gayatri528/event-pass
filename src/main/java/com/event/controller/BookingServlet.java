package com.event.controller;

import com.event.dao.BookingDAO;
import com.event.dao.EventDAO;
import com.event.model.Booking;
import com.event.model.Event;
import com.event.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Controller managing the complete ticket booking lifecycle:
 * verification, form rendering, transactional submission, and confirmation.
 */
@WebServlet({"/book-ticket", "/booking-confirmation", "/my-bookings", "/view-ticket"})
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO;
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        eventDAO = new EventDAO();
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            // Save requested URL to redirect back after login
            request.getSession().setAttribute("redirectAfterLogin", request.getRequestURI() +
                    (request.getQueryString() != null ? "?" + request.getQueryString() : ""));
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getServletPath();

        switch (path) {
            case "/book-ticket":
                showBookingForm(request, response);
                break;
            case "/booking-confirmation":
                showBookingConfirmation(request, response);
                break;
            case "/my-bookings":
                showMyBookings(request, response, currentUser.getId());
                break;
            case "/view-ticket":
                showTicket(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/events");
        }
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
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            String paymentMethod = request.getParameter("paymentMethod");

            if (quantity <= 0 || quantity > 10) {
                request.setAttribute("errorMessage", "Please select between 1 and 10 tickets.");
                Event event = eventDAO.getEventById(eventId);
                request.setAttribute("event", event);
                request.getRequestDispatcher("/booking.jsp").forward(request, response);
                return;
            }

            // Collect attendee names from dynamic inputs
            List<String> attendeeNames = new ArrayList<>();
            List<String> attendeeEmails = new ArrayList<>();
            for (int i = 1; i <= quantity; i++) {
                String name = request.getParameter("attendeeName_" + i);
                String email = request.getParameter("attendeeEmail_" + i);
                attendeeNames.add((name != null && !name.trim().isEmpty()) ? name.trim() : currentUser.getFullName());
                attendeeEmails.add((email != null && !email.trim().isEmpty()) ? email.trim() : currentUser.getEmail());
            }

            // Invoke Transactional Booking in BookingDAO
            String bookingNumber = bookingDAO.createBookingWithTransaction(
                    currentUser.getId(),
                    eventId,
                    quantity,
                    paymentMethod != null ? paymentMethod : "Demo Payment",
                    attendeeNames,
                    attendeeEmails
            );

            if (bookingNumber != null) {
                response.sendRedirect(request.getContextPath() + "/booking-confirmation?bookingNumber=" + bookingNumber);
            } else {
                request.setAttribute("errorMessage", "Booking failed! Insufficient seats available or transaction error.");
                Event event = eventDAO.getEventById(eventId);
                request.setAttribute("event", event);
                request.getRequestDispatcher("/booking.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }

    private void showBookingForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String eventIdParam = request.getParameter("eventId");
        if (eventIdParam == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }

        try {
            int eventId = Integer.parseInt(eventIdParam);
            Event event = eventDAO.getEventById(eventId);
            if (event == null || event.getAvailableSeats() <= 0) {
                response.sendRedirect(request.getContextPath() + "/events?error=sold_out");
                return;
            }
            request.setAttribute("event", event);
            request.getRequestDispatcher("/booking.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/events");
        }
    }

    private void showBookingConfirmation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bookingNumber = request.getParameter("bookingNumber");
        if (bookingNumber == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        Booking booking = bookingDAO.getBookingByNumber(bookingNumber);
        if (booking == null) {
            response.sendRedirect(request.getContextPath() + "/events");
            return;
        }
        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/bookingConfirmation.jsp").forward(request, response);
    }

    private void showMyBookings(HttpServletRequest request, HttpServletResponse response, int userId)
            throws ServletException, IOException {
        List<Booking> bookings = bookingDAO.getBookingsByUserId(userId);
        request.setAttribute("bookingsList", bookings);
        request.getRequestDispatcher("/bookingHistory.jsp").forward(request, response);
    }

    private void showTicket(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bookingNumber = request.getParameter("bookingNumber");
        if (bookingNumber == null) {
            response.sendRedirect(request.getContextPath() + "/my-bookings");
            return;
        }
        Booking booking = bookingDAO.getBookingByNumber(bookingNumber);
        if (booking == null) {
            response.sendRedirect(request.getContextPath() + "/my-bookings");
            return;
        }
        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/ticket.jsp").forward(request, response);
    }
}
