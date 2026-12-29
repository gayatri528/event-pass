-- ========================================================
-- TY B.Sc. IT Semester 5 - Advanced Java Project
-- Database Schema: event_ticket_booking
-- Author: TY B.Sc. IT Student
-- DBMS: MySQL 8.0+ / MariaDB
-- ========================================================

DROP DATABASE IF EXISTS event_ticket_booking;
CREATE DATABASE event_ticket_booking CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE event_ticket_booking;

-- --------------------------------------------------------
-- Table 1: users (Registered customers)
-- --------------------------------------------------------
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_email (email)
) ENGINE=InnoDB;

-- --------------------------------------------------------
-- Table 2: admins (Administrative accounts)
-- --------------------------------------------------------
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- --------------------------------------------------------
-- Table 3: categories (Event genre categories)
-- --------------------------------------------------------
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- --------------------------------------------------------
-- Table 4: events (Scheduled live events)
-- --------------------------------------------------------
CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    category_id INT NOT NULL,
    description TEXT NOT NULL,
    venue VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    event_time TIME NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    banner_url VARCHAR(500) DEFAULT '',
    status ENUM('UPCOMING', 'COMPLETED', 'CANCELLED') DEFAULT 'UPCOMING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_event_category FOREIGN KEY (category_id) 
        REFERENCES categories(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_event_date (event_date),
    INDEX idx_event_city (city),
    INDEX idx_event_status (status)
) ENGINE=InnoDB;

-- --------------------------------------------------------
-- Table 5: bookings (Master ticket orders)
-- --------------------------------------------------------
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_number VARCHAR(50) NOT NULL UNIQUE, -- Unique ID e.g. ETB-2026-7821
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    quantity INT NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50) NOT NULL DEFAULT 'Simulated Online',
    payment_status ENUM('PAID', 'REFUNDED') DEFAULT 'PAID',
    booking_status ENUM('CONFIRMED', 'CANCELLED') DEFAULT 'CONFIRMED',
    CONSTRAINT fk_booking_user FOREIGN KEY (user_id) 
        REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_booking_event FOREIGN KEY (event_id) 
        REFERENCES events(id) ON DELETE CASCADE,
    INDEX idx_booking_number (booking_number),
    INDEX idx_booking_user (user_id),
    INDEX idx_booking_event (event_id)
) ENGINE=InnoDB;

-- --------------------------------------------------------
-- Table 6: booking_details (Individual tickets for each attendee)
-- --------------------------------------------------------
CREATE TABLE booking_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    ticket_number VARCHAR(60) NOT NULL UNIQUE,
    attendee_name VARCHAR(100) NOT NULL,
    attendee_email VARCHAR(150),
    seat_type VARCHAR(50) DEFAULT 'Standard General',
    price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_detail_booking FOREIGN KEY (booking_id) 
        REFERENCES bookings(id) ON DELETE CASCADE,
    INDEX idx_ticket_number (ticket_number)
) ENGINE=InnoDB;

-- ========================================================
-- Realistic Sample Data Insertion
-- ========================================================

-- Insert Administrator (Default Credentials: admin / admin123)
INSERT INTO admins (username, password, full_name, email) VALUES
('admin', 'admin123', 'Prof. S. R. Kulkarni (Administrator)', 'admin@eventticket.com');

-- Insert Users
INSERT INTO users (full_name, email, phone, password) VALUES
('Rohan Sharma', 'rohan.sharma@example.com', '9820112233', 'rohan123'),
('Ananya Deshmukh', 'ananya.deshmukh@example.com', '9892334455', 'ananya123'),
('Vikram Mehta', 'vikram.mehta@example.com', '9819445566', 'vikram123');

-- Insert Categories
INSERT INTO categories (name, description) VALUES
('Music & Concerts', 'Live musical performances, acoustic tributes, rock concerts, and classical nights'),
('Tech & Innovation', 'Software conferences, AI summits, hackathons, and developer bootcamps'),
('Theater & Comedy', 'Stand-up comedy specials, dramatic plays, and improv nights'),
('Sports & Fitness', 'Cricket tournaments, marathons, football leagues, and yoga workshops'),
('Workshops & Education', 'Hands-on skill bootcamps, photography classes, and technical workshops');

-- Insert Events
INSERT INTO events (title, category_id, description, venue, city, event_date, event_time, ticket_price, total_seats, available_seats, banner_url, status) VALUES
('Acoustic Symphony Night - A.R. Rahman Live Tribute', 1, 
 'Experience an unforgettable evening featuring a 40-piece grand orchestra performing timeless melodies by Maestro A.R. Rahman with top playback vocalists.', 
 'Shanmukhananda Hall, Sion', 'Mumbai', '2026-10-15', '18:30:00', 1200.00, 350, 342, 
 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=1000&q=80', 'UPCOMING'),

('India Cloud & AI Summit 2026', 2, 
 'Flagship enterprise cloud and Generative AI summit featuring industry keynotes, architectural deep-dives, hands-on labs, and recruitment networking.', 
 'CIDCO Exhibition Centre, Vashi', 'Navi Mumbai', '2026-10-24', '09:00:00', 850.00, 500, 486, 
 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=1000&q=80', 'UPCOMING'),

('Laughter Unlimited: Stand-up Comedy Special by Zakir & Friends', 3, 
 'Two hours of clean, relatable humor and slice-of-life storytelling with India’s favorite comedy lineup. Recommended for ages 16+.', 
 'Bal Gandharva Ranga Mandir, JM Road', 'Pune', '2026-11-05', '19:00:00', 650.00, 280, 260, 
 'https://images.unsplash.com/photo-1585699324551-f6c309eedeca?auto=format&fit=crop&w=1000&q=80', 'UPCOMING'),

('Inter-College T20 Cricket Championship Finals', 4, 
 'High voltage cricket tournament finale between Mumbai University & Pune University champions. Includes cheering squads, music, and food arena.', 
 'DY Patil Stadium, Nerul', 'Navi Mumbai', '2026-11-14', '16:00:00', 300.00, 600, 575, 
 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=1000&q=80', 'UPCOMING'),

('Full-Stack Java Enterprise Bootcamp & Spring Workshop', 5, 
 'Intensive weekend hands-on workshop on JDBC, Servlets, Hibernate, Spring Core, and MySQL design. Includes course materials, certificate, and lunch.', 
 'IIT Bombay Research Park, Powai', 'Mumbai', '2026-11-21', '10:00:00', 450.00, 120, 110, 
 'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=1000&q=80', 'UPCOMING'),

('Bangalore Indie Rock Fest 2026', 1, 
 'Open-air music festival spotlighting 8 top independent rock and fusion bands, artisan stalls, and craft beverages under the Bangalore autumn sky.', 
 'Jayanthi Agro Farms, Kanakapura Road', 'Bangalore', '2026-12-05', '17:00:00', 999.00, 400, 390, 
 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?auto=format&fit=crop&w=1000&q=80', 'UPCOMING');

-- Insert Sample Bookings
INSERT INTO bookings (booking_number, user_id, event_id, quantity, ticket_price, total_amount, payment_method, payment_status, booking_status) VALUES
('ETB-2026-7821', 1, 1, 2, 1200.00, 2400.00, 'UPI / Demo NetBanking', 'PAID', 'CONFIRMED'),
('ETB-2026-9043', 2, 2, 1, 850.00, 850.00, 'Demo Credit Card', 'PAID', 'CONFIRMED');

-- Insert Sample Booking Details (Tickets)
INSERT INTO booking_details (booking_id, ticket_number, attendee_name, attendee_email, seat_type, price) VALUES
(1, 'ETB-2026-7821-T1', 'Rohan Sharma', 'rohan.sharma@example.com', 'Standard A14', 1200.00),
(1, 'ETB-2026-7821-T2', 'Kunal Sharma', 'kunal@example.com', 'Standard A15', 1200.00),
(2, 'ETB-2026-9043-T1', 'Ananya Deshmukh', 'ananya.deshmukh@example.com', 'General Hall B-09', 850.00);

-- Query to verify initial setup
SELECT 'Database setup completed successfully!' AS Status;
