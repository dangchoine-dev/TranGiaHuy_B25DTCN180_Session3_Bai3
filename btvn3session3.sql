CREATE DATABASE test_db;
USE test_db;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyen Van A', 'a@gmail.com', 'Ha Noi', '2025-05-20', 'Active'),
('Tran Thi B', 'b@gmail.com', 'Ha Noi', '2026-02-10', 'Active'),
('Le Van C', NULL, 'Ha Noi', '2025-01-15', 'Active'),       -- lỗi: không có email
('Pham Minh D', 'd@gmail.com', 'Ha Noi', '2024-12-01', 'Locked'), -- lỗi: bị khóa
('To Thi E', '', 'TP HCM', '2025-03-01', 'Active');         -- lỗi: email rỗng
SELECT 
    FullName,
    Email
FROM 
    CUSTOMERS
WHERE 
    Email IS NOT NULL
    AND Email <> ''
    AND Status = 'Active';