package com.event.model;

import java.io.Serializable;

/**
 * Individual ticket breakdown for an order (attendee info & ticket numbers).
 */
public class BookingDetail implements Serializable {
    private static final long serialVersionUID = 1L;

    private int id;
    private int bookingId;
    private String ticketNumber;
    private String attendeeName;
    private String attendeeEmail;
    private String seatType;
    private double price;

    public BookingDetail() {
    }

    public BookingDetail(int id, int bookingId, String ticketNumber, String attendeeName, String attendeeEmail, String seatType, double price) {
        this.id = id;
        this.bookingId = bookingId;
        this.ticketNumber = ticketNumber;
        this.attendeeName = attendeeName;
        this.attendeeEmail = attendeeEmail;
        this.seatType = seatType;
        this.price = price;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }

    public String getTicketNumber() { return ticketNumber; }
    public void setTicketNumber(String ticketNumber) { this.ticketNumber = ticketNumber; }

    public String getAttendeeName() { return attendeeName; }
    public void setAttendeeName(String attendeeName) { this.attendeeName = attendeeName; }

    public String getAttendeeEmail() { return attendeeEmail; }
    public void setAttendeeEmail(String attendeeEmail) { this.attendeeEmail = attendeeEmail; }

    public String getSeatType() { return seatType; }
    public void setSeatType(String seatType) { this.seatType = seatType; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
}
