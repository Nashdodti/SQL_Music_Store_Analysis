-- Music Store Database Schema
-- This script creates the database schema for a digital music store

-- Create database
CREATE DATABASE IF NOT EXISTS music_store;
USE music_store;

-- Table: artist
CREATE TABLE artist (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120) NOT NULL
);

-- Table: album
CREATE TABLE album (
    album_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(160) NOT NULL,
    artist_id INT NOT NULL,
    FOREIGN KEY (artist_id) REFERENCES artist(artist_id) ON DELETE CASCADE
);

-- Table: track
CREATE TABLE track (
    track_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    album_id INT,
    media_type_id INT NOT NULL,
    genre_id INT,
    composer VARCHAR(220),
    milliseconds INT NOT NULL,
    bytes INT,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (album_id) REFERENCES album(album_id) ON DELETE CASCADE
);

-- Table: genre
CREATE TABLE genre (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120)
);

-- Table: media_type
CREATE TABLE media_type (
    media_type_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120)
);

-- Table: playlist
CREATE TABLE playlist (
    playlist_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120)
);

-- Table: playlist_track (junction table for many-to-many relationship)
CREATE TABLE playlist_track (
    playlist_id INT NOT NULL,
    track_id INT NOT NULL,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id) REFERENCES playlist(playlist_id) ON DELETE CASCADE,
    FOREIGN KEY (track_id) REFERENCES track(track_id) ON DELETE CASCADE
);

-- Table: employee
CREATE TABLE employee (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    last_name VARCHAR(20) NOT NULL,
    first_name VARCHAR(20) NOT NULL,
    title VARCHAR(30),
    reports_to INT,
    birth_date DATETIME,
    hire_date DATETIME,
    address VARCHAR(70),
    city VARCHAR(40),
    state VARCHAR(40),
    country VARCHAR(40),
    postal_code VARCHAR(10),
    phone VARCHAR(24),
    fax VARCHAR(24),
    email VARCHAR(60),
    FOREIGN KEY (reports_to) REFERENCES employee(employee_id)
);

-- Table: customer
CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    company VARCHAR(80),
    address VARCHAR(70),
    city VARCHAR(40),
    state VARCHAR(40),
    country VARCHAR(40),
    postal_code VARCHAR(10),
    phone VARCHAR(24),
    fax VARCHAR(24),
    email VARCHAR(60) NOT NULL,
    support_rep_id INT,
    FOREIGN KEY (support_rep_id) REFERENCES employee(employee_id)
);

-- Table: invoice
CREATE TABLE invoice (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    invoice_date DATETIME NOT NULL,
    billing_address VARCHAR(70),
    billing_city VARCHAR(40),
    billing_state VARCHAR(40),
    billing_country VARCHAR(40),
    billing_postal_code VARCHAR(10),
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE
);

-- Table: invoice_line
CREATE TABLE invoice_line (
    invoice_line_id INT PRIMARY KEY AUTO_INCREMENT,
    invoice_id INT NOT NULL,
    track_id INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id) ON DELETE CASCADE,
    FOREIGN KEY (track_id) REFERENCES track(track_id)
);

-- Add indexes for better query performance
CREATE INDEX idx_album_artist ON album(artist_id);
CREATE INDEX idx_track_album ON track(album_id);
CREATE INDEX idx_track_genre ON track(genre_id);
CREATE INDEX idx_customer_support ON customer(support_rep_id);
CREATE INDEX idx_invoice_customer ON invoice(customer_id);
CREATE INDEX idx_invoice_line_invoice ON invoice_line(invoice_id);
CREATE INDEX idx_invoice_line_track ON invoice_line(track_id);
CREATE INDEX idx_employee_reports ON employee(reports_to);
