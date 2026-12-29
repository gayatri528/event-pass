package com.event.dao;

import com.event.model.Booking;
import com.event.model.BookingDetail;
import com.event.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * BookingDAO implements critical transactional booking and cancellation logic:
 * 1. Seat availability check (SELECT FOR UPDATE)
 * 2. Quantity validation
 * 3. Atomic booking creation & individual ticket generation
 * 4. Available seat reduction
 * 5. Rollback on failure, commit on success
 * 6. Booking cancellation with seat restoration
 */
public class BookingDAO {

    /**
     * Executes atomic booking creation within a single JDBC transaction.
     * @return Generated unique booking number on success, or null on failure.
     */
    public String createBookingWithTransaction(int userId, int eventId, int quantity,
                                              String paymentMethod, List<String> attendeeNames,
                                              List<String> attendeeEmails) {
        Connection conn = null;
        PreparedStatement checkSeatsStmt = null;
        PreparedStatement insertBookingStmt = null;
        PreparedStatement insertDetailStmt = null;
        PreparedStatement updateSeatsStmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            // BEGIN JDBC TRANSACTION
            conn.setAutoCommit(false);

            // Step 1: Check available seats with row-level lock (FOR UPDATE)
            String checkSeatsSql = "SELECT ticket_price, available_seats, status FROM events WHERE id = ? FOR UPDATE";
            checkSeatsStmt = conn.prepareStatement(checkSeatsSql);
            checkSeatsStmt.setInt(1, eventId);
            rs = checkSeatsStmt.executeQuery();

            if (!rs.next()) {
                conn.rollback();
                return null; // Event not found
            }

            double ticketPrice = rs.getDouble("ticket_price");
            int availableSeats = rs.getInt("available_seats");
            String status = rs.getString("status");

            if (!"UPCOMING".equalsIgnoreCase(status) || availableSeats < quantity) {
                conn.rollback();
                return null; // Insufficient seats
            }

            // Step 2: Calculate total amount and generate unique Booking ID
            double totalAmount = ticketPrice * quantity;
            int randomSuffix = (int) (Math.random() * 9000) + 1000;
            String bookingNumber = "ETB-" + java.time.Year.now().getValue() + "-" + randomSuffix;

            // Step 3: Insert into bookings table
            String insertBookingSql = "INSERT INTO bookings (booking_number, user_id, event_id, quantity, " +
                    "ticket_price, total_amount, payment_method, payment_status, booking_status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, 'PAID', 'CONFIRMED')";

            insertBookingStmt = conn.prepareStatement(insertBookingSql, Statement.RETURN_GENERATED_KEYS);
            insertBookingStmt.setString(1, bookingNumber);
            insertBookingStmt.setInt(2, userId);
            insertBookingStmt.setInt(3, eventId);
            insertBookingStmt.setInt(4, quantity);
            insertBookingStmt.setDouble(5, ticketPrice);
            insertBookingStmt.setDouble(6, totalAmount);
            insertBookingStmt.setString(7, paymentMethod);

            int affectedRows = insertBookingStmt.executeUpdate();
            if (affectedRows == 0) {
                conn.rollback();
                return null;
            }

            int bookingId = 0;
            try (ResultSet generatedKeys = insertBookingStmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    bookingId = generatedKeys.getInt(1);
                } else {
                    conn.rollback();
                    return null;
                }
            }

            // Step 4: Insert individual booking details (tickets)
            String insertDetailSql = "INSERT INTO booking_details (booking_id, ticket_number, attendee_name, attendee_email, seat_type, price) " +
                    "VALUES (?, ?, ?, ?, ?, ?)";
            insertDetailStmt = conn.prepareStatement(insertDetailSql);

            for (int i = 0; i < quantity; i++) {
                String ticketNum = bookingNumber + "-T" + (i + 1);
                String name = (attendeeNames != null && attendeeNames.size() > i) ? attendeeNames.get(i) : "Guest Attendee " + (i + 1);
                String email = (attendeeEmails != null && attendeeEmails.size() > i) ? attendeeEmails.get(i) : "";
                String seatType = "Standard Hall Sec-" + (char)('A' + (i % 6)) + (10 + i);

                insertDetailStmt.setInt(1, bookingId);
                insertDetailStmt.setString(2, ticketNum);
                insertDetailStmt.setString(3, name);
                insertDetailStmt.setString(4, email);
                insertDetailStmt.setString(5, seatType);
                insertDetailStmt.setDouble(6, ticketPrice);
                insertDetailStmt.addBatch();
            }
            insertDetailStmt.executeBatch();

            // Step 5: Reduce available seats
            String updateSeatsSql = "UPDATE events SET available_seats = available_seats - ? WHERE id = ?";
            updateSeatsStmt = conn.prepareStatement(updateSeatsSql);
            updateSeatsStmt.setInt(1, quantity);
            updateSeatsStmt.setInt(2, eventId);
            updateSeatsStmt.executeUpdate();

            // COMMIT TRANSACTION
            conn.commit();
            return bookingNumber;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback(); // Rollback all operations on error
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (checkSeatsStmt != null) checkSeatsStmt.close();
                if (insertBookingStmt != null) insertBookingStmt.close();
                if (insertDetailStmt != null) insertDetailStmt.close();
                if (updateSeatsStmt != null) updateSeatsStmt.close();
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * Cancels an existing booking and restores seats back to the event.
     */
    public boolean cancelBookingWithTransaction(int bookingId, int userId) {
        Connection conn = null;
        PreparedStatement checkStmt = null;
        PreparedStatement updateBookingStmt = null;
        PreparedStatement restoreSeatsStmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Step 1: Verify booking ownership and current status
            String checkSql = "SELECT event_id, quantity, booking_status FROM bookings WHERE id = ? AND user_id = ? FOR UPDATE";
            checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setInt(1, bookingId);
            checkStmt.setInt(2, userId);
            rs = checkStmt.executeQuery();

            if (!rs.next()) {
                conn.rollback();
                return false;
            }

            int eventId = rs.getInt("event_id");
            int quantity = rs.getInt("quantity");
            String status = rs.getString("booking_status");

            if ("CANCELLED".equalsIgnoreCase(status)) {
                conn.rollback();
                return false; // Already cancelled
            }

            // Step 2: Mark booking as CANCELLED and payment as REFUNDED
            String updateBookingSql = "UPDATE bookings SET booking_status = 'CANCELLED', payment_status = 'REFUNDED' WHERE id = ?";
            updateBookingStmt = conn.prepareStatement(updateBookingSql);
            updateBookingStmt.setInt(1, bookingId);
            updateBookingStmt.executeUpdate();

            // Step 3: Restore available seats in events table
            String restoreSeatsSql = "UPDATE events SET available_seats = available_seats + ? WHERE id = ?";
            restoreSeatsStmt = conn.prepareStatement(restoreSeatsSql);
            restoreSeatsStmt.setInt(1, quantity);
            restoreSeatsStmt.setInt(2, eventId);
            restoreSeatsStmt.executeUpdate();

            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            return false;
        } finally {
            try {
                if (rs != null) rs.close();
                if (checkStmt != null) checkStmt.close();
                if (updateBookingStmt != null) updateBookingStmt.close();
                if (restoreSeatsStmt != null) restoreSeatsStmt.close();
                if (conn != null) {
                    conn.setAutoCommit(true);
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, e.title AS event_title, e.event_date, e.event_time, e.venue, e.city, e.banner_url " +
                     "FROM bookings b JOIN events e ON b.event_id = e.id " +
                     "WHERE b.user_id = ? ORDER BY b.booking_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToBooking(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Booking getBookingByNumber(String bookingNumber) {
        String sql = "SELECT b.*, u.full_name AS user_full_name, u.email AS user_email, u.phone AS user_phone, " +
                     "e.title AS event_title, e.event_date, e.event_time, e.venue, e.city, e.banner_url " +
                     "FROM bookings b " +
                     "JOIN users u ON b.user_id = u.id " +
                     "JOIN events e ON b.event_id = e.id " +
                     "WHERE b.booking_number = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, bookingNumber);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Booking b = mapResultSetToBooking(rs);
                    b.setDetails(getBookingDetails(b.getId()));
                    return b;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<BookingDetail> getBookingDetails(int bookingId) {
        List<BookingDetail> details = new ArrayList<>();
        String sql = "SELECT * FROM booking_details WHERE booking_id = ? ORDER BY id ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BookingDetail d = new BookingDetail();
                    d.setId(rs.getInt("id"));
                    d.setBookingId(rs.getInt("booking_id"));
                    d.setTicketNumber(rs.getString("ticket_number"));
                    d.setAttendeeName(rs.getString("attendee_name"));
                    d.setAttendeeEmail(rs.getString("attendee_email"));
                    d.setSeatType(rs.getString("seat_type"));
                    d.setPrice(rs.getDouble("price"));
                    details.add(d);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return details;
    }

    public List<Booking> getAllBookingsForAdmin(String searchKeyword) {
        List<Booking> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT b.*, u.full_name AS user_full_name, u.email AS user_email, u.phone AS user_phone, " +
            "e.title AS event_title, e.event_date, e.event_time, e.venue, e.city, e.banner_url " +
            "FROM bookings b " +
            "JOIN users u ON b.user_id = u.id " +
            "JOIN events e ON b.event_id = e.id "
        );

        if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
            sql.append("WHERE b.booking_number LIKE ? OR u.full_name LIKE ? OR e.title LIKE ? ");
        }
        sql.append("ORDER BY b.booking_date DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
                String term = "%" + searchKeyword.trim() + "%";
                ps.setString(1, term);
                ps.setString(2, term);
                ps.setString(3, term);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToBooking(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public int getTotalBookingsCount() {
        String sql = "SELECT COUNT(*) FROM bookings WHERE booking_status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalTicketsSoldCount() {
        String sql = "SELECT COALESCE(SUM(quantity), 0) FROM bookings WHERE booking_status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM bookings WHERE booking_status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    private Booking mapResultSetToBooking(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setId(rs.getInt("id"));
        b.setBookingNumber(rs.getString("booking_number"));
        b.setUserId(rs.getInt("user_id"));
        b.setEventId(rs.getInt("event_id"));
        b.setQuantity(rs.getInt("quantity"));
        b.setTicketPrice(rs.getDouble("ticket_price"));
        b.setTotalAmount(rs.getDouble("total_amount"));
        b.setBookingDate(rs.getTimestamp("booking_date"));
        b.setPaymentMethod(rs.getString("payment_method"));
        b.setPaymentStatus(rs.getString("payment_status"));
        b.setBookingStatus(rs.getString("booking_status"));

        b.setEventTitle(rs.getString("event_title"));
        b.setEventDate(rs.getDate("event_date"));
        b.setEventTime(rs.getTime("event_time"));
        b.setVenue(rs.getString("venue"));
        b.setCity(rs.getString("city"));
        b.setBannerUrl(rs.getString("banner_url"));

        try {
            b.setUserFullName(rs.getString("user_full_name"));
            b.setUserEmail(rs.getString("user_email"));
            b.setUserPhone(rs.getString("user_phone"));
        } catch (SQLException ignored) {}

        return b;
    }
}
