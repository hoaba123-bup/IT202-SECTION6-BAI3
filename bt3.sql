CREATE DATABASE anti_fraud;
USE anti_fraud;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(50)
);

INSERT INTO Bookings (user_id, status) VALUES

-- User 1 (đủ điều kiện: >=10 đơn, >5 cancelled)
(1, 'COMPLETED'),
(1, 'CANCELLED'),
(1, 'CANCELLED'),
(1, 'CANCELLED'),
(1, 'CANCELLED'),
(1, 'CANCELLED'),
(1, 'CANCELLED'),
(1, 'PENDING'),
(1, 'COMPLETED'),
(1, 'CANCELLED'),
(1, 'COMPLETED'),

-- User 2 (không đủ cancelled)
(2, 'COMPLETED'),
(2, 'COMPLETED'),
(2, 'CANCELLED'),
(2, 'PENDING'),
(2, 'COMPLETED'),
(2, 'COMPLETED'),
(2, 'PENDING'),
(2, 'COMPLETED'),
(2, 'COMPLETED'),
(2, 'COMPLETED'),

-- User 3 (không đủ tổng đơn)
(3, 'CANCELLED'),
(3, 'CANCELLED'),
(3, 'CANCELLED'),
(3, 'CANCELLED'),
(3, 'CANCELLED'),
(3, 'CANCELLED'),

-- User 4 (đủ tổng nhưng thiếu cancelled)
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'COMPLETED'),
(4, 'CANCELLED');

select user_id, count(status) Total, sum(status='CANCELLED') Cancel from Bookings
group by user_id
having total >=10 and Cancel>=5;