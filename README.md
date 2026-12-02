# Event Ticket Booking System
## Advanced Java Web Application

### Abstract

The "Event Ticket Booking System" is a robust, enterprise-grade web application developed as part of the TY B.Sc. IT Semester 5 Advanced Java curriculum. 

The system automates the complete ticketing lifecycle for live entertainment, technical conferences, athletic tournaments, and educational workshops. Built strictly using core enterprise technologies—Java, JSP, Servlets, JDBC, and MySQL running on the Apache Tomcat web container—the application follows a clean Model-View-Controller (MVC) architectural pattern.

Key user capabilities include secure account registration, authentication, browsing and searching upcoming events, multi-parameter filtering (by category, city, and date), live available seat inspection, dynamic ticket price calculation, atomic multi-ticket reservation with JDBC transactional concurrency protection, instant digital boarding pass generation with QR verification, booking history tracking, and cancellation with automatic seat restoration.

The administrative sub-system empowers system managers with a comprehensive dashboard featuring real-time business metrics (total bookings, revenue, tickets sold, and registered users), complete CRUD event management, category organization, and transactional customer audits. By eliminating heavyweight third-party frameworks, the project demonstrates an authentic, foundational mastery of Java Enterprise web standards.


### Architecture & Specs
- **Pattern:** Model-View-Controller (MVC)
- **Technologies:** Java, JSP, Servlets, JDBC, MySQL, HTML5, CSS3, JavaScript
- **Web Container:** Apache Tomcat 8.5 / 9.0 / 10.1
- **Database:** MySQL 8.0+

### Setup Instructions

Step-by-Step Setup and Execution Guide for Academic Evaluators:

Prerequisites:
- Java Development Kit (JDK 8, 11, 17, or 21) installed and configured in PATH.
- Apache Tomcat Server (Version 8.5, 9.0, or 10.1).
- MySQL Server (Version 8.0+) & MySQL Workbench or phpMyAdmin.
- IDE: Eclipse IDE for Enterprise Java and Web Developers, NetBeans 12+, or IntelliJ IDEA Ultimate.

Step 1: Database Setup
1. Open MySQL Command Line Client or MySQL Workbench.
2. Execute the provided script "database/event_ticket_booking.sql".
3. Verify that all 6 tables (users, admins, categories, events, bookings, booking_details) are created and sample data is seeded.
4. If your MySQL root password is not "password", open "src/main/java/com/event/util/DBConnection.java" and update the PASSWORD constant.

Step 2: Project Import into Eclipse IDE
1. Open Eclipse IDE -> File -> Import -> Existing Projects into Workspace (or Existing Maven Projects).
2. Select the "EventTicketBookingSystem" root folder and click Finish.
3. Right click project -> Properties -> Java Build Path -> Libraries:
   - Ensure JRE System Library is set to JDK 8 or higher.
   - Ensure Apache Tomcat runtime library is present.
   - Ensure mysql-connector-j-8.x.jar is present in WEB-INF/lib.

Step 3: Tomcat Deployment
1. Go to the "Servers" tab in Eclipse.
2. Right-click -> New -> Server -> Select "Apache Tomcat v9.0" (or installed version).
3. Add "EventTicketBookingSystem" to the configured web modules.
4. Start the Tomcat Server.

Step 4: Access the Application
- Public Web Portal: http://localhost:8080/EventTicketBookingSystem/
- Admin Portal: http://localhost:8080/EventTicketBookingSystem/admin/login
  Default Admin Username: admin
  Default Admin Password: admin123


### Entity Relationship Description

Entity-Relationship (ER) Diagram Specifications:

1. USERS Entity:
   - Primary Key: id (INT AUTO_INCREMENT)
   - Attributes: full_name (VARCHAR), email (VARCHAR UNIQUE), phone (VARCHAR), password (VARCHAR), created_at (TIMESTAMP)
   - Relationships: One-to-Many with BOOKINGS (1 user can have 0 or many bookings).

2. ADMINS Entity:
   - Primary Key: id (INT AUTO_INCREMENT)
   - Attributes: username (VARCHAR UNIQUE), password (VARCHAR), full_name (VARCHAR), email (VARCHAR), created_at (TIMESTAMP)

3. CATEGORIES Entity:
   - Primary Key: id (INT AUTO_INCREMENT)
   - Attributes: name (VARCHAR UNIQUE), description (TEXT), created_at (TIMESTAMP)
   - Relationships: One-to-Many with EVENTS (1 category contains multiple events).

4. EVENTS Entity:
   - Primary Key: id (INT AUTO_INCREMENT)
   - Foreign Key: category_id (REFERENCES categories.id ON DELETE CASCADE)
   - Attributes: title (VARCHAR), description (TEXT), venue (VARCHAR), city (VARCHAR), event_date (DATE), event_time (TIME), ticket_price (DECIMAL), total_seats (INT), available_seats (INT), banner_url (VARCHAR), status (ENUM), created_at (TIMESTAMP)
   - Relationships: One-to-Many with BOOKINGS.

5. BOOKINGS Entity (Master Order):
   - Primary Key: id (INT AUTO_INCREMENT)
   - Foreign Keys: user_id (REFERENCES users.id), event_id (REFERENCES events.id)
   - Attributes: booking_number (VARCHAR UNIQUE), quantity (INT), ticket_price (DECIMAL), total_amount (DECIMAL), booking_date (TIMESTAMP), payment_method (VARCHAR), payment_status (ENUM), booking_status (ENUM)
   - Relationships: One-to-Many with BOOKING_DETAILS.

6. BOOKING_DETAILS Entity (Individual Ticket Breakdown):
   - Primary Key: id (INT AUTO_INCREMENT)
   - Foreign Key: booking_id (REFERENCES bookings.id ON DELETE CASCADE)
   - Attributes: ticket_number (VARCHAR UNIQUE), attendee_name (VARCHAR), attendee_email (VARCHAR), seat_type (VARCHAR), price (DECIMAL).


### Data Flow Diagram Description

Data Flow Diagrams (DFD) Description:

1. Level 0 DFD (Context Diagram):
   - External Entities: Customer (User) and Administrator.
   - Central Process: (0.0) Event Ticket Booking System.
   - User Inputs: Registration details, Login credentials, Search/Filter criteria, Booking requests, Cancellation requests.
   - System Outputs to User: Event listings, Real-time seat availability, Digital ticket/confirmation, Booking history.
   - Admin Inputs: Login credentials, New event information, Category details, Status updates.
   - System Outputs to Admin: Analytic reports, Booking summaries, User audits, Database status.

2. Level 1 DFD (Subsystem Processes):
   - Process 1.0: User Management (Authenticate User, Register User, Profile Update) -> Data Store: D1 (Users)
   - Process 2.0: Event Discovery (Search Events, Filter by Category/City/Date, View Details) -> Data Store: D2 (Events), D3 (Categories)
   - Process 3.0: Ticket Reservation (Validate Seats, Atomic Booking Transaction, Deduct Seats) -> Data Store: D2 (Events), D4 (Bookings), D5 (Booking Details)
   - Process 4.0: Ticket Cancellation (Verify Booking, Mark Cancelled, Increment Seats) -> Data Store: D2 (Events), D4 (Bookings)
   - Process 5.0: Admin Management (Manage Events, Categories, View Analytics) -> Data Store: D1, D2, D3, D4

3. Level 2 DFD (Process 3.0 - Ticket Reservation Sub-Process):
   - 3.1 Check Seat Capacity: Queries Events table to ensure available_seats >= requested_quantity.
   - 3.2 Calculate Total Price: Multiplies unit ticket price by requested quantity.
   - 3.3 Create Master Booking: Inserts order row into Bookings table and obtains generated booking ID.
   - 3.4 Generate Individual Tickets: Batches individual attendee rows into Booking Details table.
   - 3.5 Decrement Available Seats: Executes UPDATE events SET available_seats = available_seats - quantity.
   - 3.6 Issue Digital Pass: Formats digital ticket with barcode and QR for display on confirmation screen.

