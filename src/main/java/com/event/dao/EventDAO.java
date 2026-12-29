package com.event.dao;

import com.event.model.Event;
import com.event.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * EventDAO handles event queries, dynamic filtering, search, and CRUD updates.
 */
public class EventDAO {

    public List<Event> getAllUpcomingEvents() {
        List<Event> list = new ArrayList<>();
        String sql = "SELECT e.*, c.name AS category_name FROM events e " +
                     "JOIN categories c ON e.category_id = c.id " +
                     "WHERE e.status = 'UPCOMING' ORDER BY e.event_date ASC, e.event_time ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToEvent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Event> searchAndFilterEvents(String keyword, Integer categoryId, String city, String dateStr) {
        List<Event> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT e.*, c.name AS category_name FROM events e " +
            "JOIN categories c ON e.category_id = c.id WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (e.title LIKE ? OR e.venue LIKE ? OR e.description LIKE ?) ");
            String term = "%" + keyword.trim() + "%";
            params.add(term);
            params.add(term);
            params.add(term);
        }

        if (categoryId != null && categoryId > 0) {
            sql.append("AND e.category_id = ? ");
            params.add(categoryId);
        }

        if (city != null && !city.trim().isEmpty() && !city.equalsIgnoreCase("All")) {
            sql.append("AND e.city = ? ");
            params.add(city.trim());
        }

        if (dateStr != null && !dateStr.trim().isEmpty()) {
            sql.append("AND e.event_date >= ? ");
            params.add(Date.valueOf(dateStr.trim()));
        }

        sql.append("ORDER BY e.event_date ASC, e.event_time ASC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToEvent(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Event getEventById(int id) {
        String sql = "SELECT e.*, c.name AS category_name FROM events e " +
                     "JOIN categories c ON e.category_id = c.id WHERE e.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToEvent(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Event> getAllEventsForAdmin() {
        List<Event> list = new ArrayList<>();
        String sql = "SELECT e.*, c.name AS category_name FROM events e " +
                     "JOIN categories c ON e.category_id = c.id ORDER BY e.id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToEvent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addEvent(Event event) {
        String sql = "INSERT INTO events (title, category_id, description, venue, city, event_date, event_time, ticket_price, total_seats, available_seats, banner_url, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, event.getTitle());
            ps.setInt(2, event.getCategoryId());
            ps.setString(3, event.getDescription());
            ps.setString(4, event.getVenue());
            ps.setString(5, event.getCity());
            ps.setDate(6, event.getEventDate());
            ps.setTime(7, event.getEventTime());
            ps.setDouble(8, event.getTicketPrice());
            ps.setInt(9, event.getTotalSeats());
            ps.setInt(10, event.getTotalSeats()); // initial available seats = total seats
            ps.setString(11, event.getBannerUrl());
            ps.setString(12, event.getStatus() != null ? event.getStatus() : "UPCOMING");

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateEvent(Event event) {
        String sql = "UPDATE events SET title = ?, category_id = ?, description = ?, venue = ?, city = ?, " +
                     "event_date = ?, event_time = ?, ticket_price = ?, total_seats = ?, banner_url = ?, status = ? " +
                     "WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, event.getTitle());
            ps.setInt(2, event.getCategoryId());
            ps.setString(3, event.getDescription());
            ps.setString(4, event.getVenue());
            ps.setString(5, event.getCity());
            ps.setDate(6, event.getEventDate());
            ps.setTime(7, event.getEventTime());
            ps.setDouble(8, event.getTicketPrice());
            ps.setInt(9, event.getTotalSeats());
            ps.setString(10, event.getBannerUrl());
            ps.setString(11, event.getStatus());
            ps.setInt(12, event.getId());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteEvent(int id) {
        String sql = "DELETE FROM events WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<String> getAllDistinctCities() {
        List<String> cities = new ArrayList<>();
        String sql = "SELECT DISTINCT city FROM events WHERE city IS NOT NULL ORDER BY city ASC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                cities.add(rs.getString("city"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cities;
    }

    public int getTotalEventsCount() {
        String sql = "SELECT COUNT(*) FROM events";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Event mapResultSetToEvent(ResultSet rs) throws SQLException {
        Event event = new Event();
        event.setId(rs.getInt("id"));
        event.setTitle(rs.getString("title"));
        event.setCategoryId(rs.getInt("category_id"));
        event.setCategoryName(rs.getString("category_name"));
        event.setDescription(rs.getString("description"));
        event.setVenue(rs.getString("venue"));
        event.setCity(rs.getString("city"));
        event.setEventDate(rs.getDate("event_date"));
        event.setEventTime(rs.getTime("event_time"));
        event.setTicketPrice(rs.getDouble("ticket_price"));
        event.setTotalSeats(rs.getInt("total_seats"));
        event.setAvailableSeats(rs.getInt("available_seats"));
        event.setBannerUrl(rs.getString("banner_url"));
        event.setStatus(rs.getString("status"));
        event.setCreatedAt(rs.getTimestamp("created_at"));
        return event;
    }
}
