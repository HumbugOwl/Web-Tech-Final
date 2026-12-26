CREATE DATABASE IF NOT EXISTS medicore_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE medicore_db;

-- users: all accounts, with a role for each
-- appointments: bookings, linked to users by user_id
-- departments: list of department names

CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    address VARCHAR(500) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('patient','doctor','receptionist','admin') NOT NULL DEFAULT 'patient',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- users: all accounts, with a role for each
-- appointments: bookings, linked to users by user_id
-- departments: list of department names

CREATE TABLE IF NOT EXISTS appointments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    department VARCHAR(100) NOT NULL,
    doctor VARCHAR(100) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time VARCHAR(20) NOT NULL,
    reason VARCHAR(1000) NOT NULL,
    status ENUM('Pending','Approved','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_appointments_user FOREIGN KEY (user_id)
      REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- users: all accounts, with a role for each
-- appointments: bookings, linked to users by user_id
-- departments: list of department names

CREATE TABLE IF NOT EXISTS departments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT IGNORE INTO departments (name) VALUES
('Cardiology'),('Neurology'),('General Medicine'),
('Orthopedics'),('Dermatology'),('Pediatrics');

