DROP DATABASE IF EXISTS hotel_management;
CREATE DATABASE hotel_management;
USE hotel_management;

CREATE TABLE Guests (
	guest_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    loyalty_points INT DEFAULT 0
    -- CHECK(loyalty_points > 0)
);

CREATE TABLE Guest_Profiles (
	profile_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT NOT NULL,
    address VARCHAR(100) NOT NULL,
    birthday DATE NOT NULL,
    national_id VARCHAR(15) NOT NULL UNIQUE,
    
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id)
);

CREATE TABLE Rooms (
	room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(10) NOT NULL,
    room_type VARCHAR(10) NOT NULL,
    price_per_night DECIMAL(10, 0) NOT NULL,
    room_status VARCHAR(20) NOT NULL
    
);

CREATE TABLE Bookings (
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT NOT NULL,
    check_in_date DATETIME NOT NULL,
    check_out_date DATETIME NOT NULL,
    total_charge DECIMAL(10, 0) NOT NULL,
    booking_status VARCHAR(10) NOT NULL,
    room_id INT NOT NULL,
    
	FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
	FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

CREATE TABLE Room_Log (
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    change_note TEXT NOT NULL,
    logged_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

INSERT INTO Guests
VALUES
(1, 'Nguyen Van A', 'anv@gmail.com', '901234567', 150),
(2, 'Tran Thi B', 'btt@gmail.com', '912345678', 500),
(3, 'Le Van C', 'cle@yahoo.com', '922334455', 0),
(4, 'Pham Minh D', 'dpham@hotmail.com', '933445566', 1000),
(5, 'Hoang Van E', 'ehoang@gmail.com', '944556677', 20);

INSERT INTO Guest_Profiles
VALUES
(101, 1, '123 Le Loi, Q1, HCM', '1990/5/15', 12345),
(102, 2, '456 Nguyen Hue, Q1, HCM', '1985/10/20', 23456),
(103, 3, '789 Phan Chu Trinh, Da Nang', '1995/12/1', 34567),
(104, 4, '101 Hoang Ha Tham, Ha Noi', '1988/3/25', 45678),
(105, 5, '202 Tran Hung Dao, Can Tho', '2000/7/10', 56789);

INSERT INTO Rooms
VALUES
(1, 'Room 101', 'Standard', '100000', 'Available'),
(2, 'Room 202', 'Deluxe', '5000000', 'Occupied'),
(3, 'Room 303', 'Suite', '300000', 'Available'),
(4, 'Room 104', 'Standard', '200000', 'Occupied'),
(5, 'Room 205', 'Deluxe', '2000000', 'Maintenance');

INSERT INTO Bookings
VALUES 
(1001, 1, '2023/11/15 10:30', '2023/11/18 12:00', '300000', 'Completed', 1),
(1002, 2, '2023/12/1 14:20', '2023/12/4 12:00', '20000000', 'Completed', 2),
(1003, 1, '2021/1/10 9:15', '2023/1/11 12:00', '5000000', 'Pending', 2),
(1004, 3, '2023/5/20 16:45', '2023/5/22 12:00', '900000', 'Cancelled', 3),
(1005, 4, '2024/1/18 11:00', '2024/1/20 12:00', '8000000', 'Completed', 4);

INSERT INTO Room_Log
VALUES 
(1, 1, 'Check-in', 'Guest checked in', '2023/10/1 8:00'),
(2, 1, 'Check-out', 'Guest checked out', '2023/12/15 10:35'),
(3, 4, 'Maintenance', 'Room reported as damaged', '2023/11/20 15:00'),
(4, 2, 'Check-in', 'New guest arrival', '2023/11/25 9:00'),
(5, 3, 'Maintenance', 'Schedule maintenance', '2023/12/1 13:00');

UPDATE Guests
SET loyalty_points = loyalty_points + 200
WHERE email LIKE ("@gmail.com");

/*
DELETE FROM Room_Log
WHERE logged_at < '10/11/2023 00:00';
*/

-- PHẦN 2: TRUY VẤN
-- Câu 1
SELECT room_name, price_per_night, room_status FROM Rooms
WHERE price_per_night > 1000000 OR room_status = 'Maintenance' OR room_type = 'Suite';

-- Câu 2
SELECT full_name, email FROM Guests
WHERE email IN ("@gmail.com") AND loyalty_points BETWEEN 50 AND 300;

-- Câu 3
SELECT * FROM Bookings
ORDER BY total_charge DESC
LIMIT 3 OFFSET 1;

-- PHẦN 3: TRUY VẤN NÂNG CAO
-- Câu 1
SELECT g.full_name, 
		gp.national_id,
        b.booking_id, 
        b.check_in_date,
        b.total_charge 
FROM Guests g
SELECT Bookings b
JOIN g.guest_id = b.guest_id;

-- Câu 2
SELECT g.guest_id, g.full_name, g.email, g.phone, b.total_charge FROM Guest g
WHERE total_charge > 20000000;

-- Câu 3
SELECT 