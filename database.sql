-- Create database
CREATE DATABASE IF NOT EXISTS medbook_simple;
USE medbook_simple;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create doctors table
CREATE TABLE IF NOT EXISTS doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample doctors
INSERT INTO doctors (first_name, last_name, specialization) VALUES
('Ahmed', 'Ben Ali', 'Cardiology'),
('Fatima', 'Karray', 'Dermatology'),
('Mohamed', 'Jebali', 'Neurology'),
('Leila', 'Mansouri', 'Pediatrics'),
('Karim', 'Saidi', 'Orthopedics');
