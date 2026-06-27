CREATE DATABASE final_db;
USE final_db;

CREATE TABLE Shippers(
driver_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
phone_number VARCHAR(15) PRIMARY KEY ,
license_type VARCHAR(3) NOT NULL,
rating decimal(10,2) CHECK(rating BETWEEN 0.0 and 5.0) DEFAULT 5.0
);

CREATE TABLE Vehicle_Details(
vehicle_id VARCHAR(5) PRIMARY KEY ,
driver_id INT,
license_plate VARCHAR(20) PRIMARY KEY,
vehicle_type VARCHAR(20) NOT NULL,
max_payload INT CHECK(max_payload > 0),

FOREIGN KEY (driver_id)
REFERENCES Shippers(driver_id)
);

CREATE TABLE Shipments(
shipment_id VARCHAR(10) PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
actual_weight DECIMAL(10,2) CHECK(actual_weight > 0.0),
shipment_value INT NOT NULL,
shipment_status VARCHAR(100) NOT NULL
);

CREATE TABLE Delivey_Orders(
order_id VARCHAR(10) PRIMARY KEY,
shipment_id VARCHAR(10),
driver_id INT,
vehicle_id VARCHAR(5),
assigned_time DATETIME DEFAULT CURRENT_TIMESTAMP,
shipping_fee INT NOT NUll,
order_status VARCHAR(20) NOT NULL,

FOREIGN KEY shipment_id
REFERENCES Shipments(shipment_id),

FOREIGN KEY driver_id
REFERENCE Shippers(driver_id)

FOREIGN KEY vehicle_id
REFERENCES Vehicle_Details(vehicle_id)

);

CREATE TABLE Delivery_Log(
log_id INT PRIMARY KEY AUTO_INCREMENT,
order_id VARCHAR(10),
current_location DATETIME DEFAULT LOCALTIMESTAMP,
log_time DATETIME DEFAULT CURRENT_TIMESTAMP,
note VARCHAR(200),

FOREIGN KEY order_id
REFERENCES Delivery_Orders(order_id)
);

INSERT INTO Shippers(full_name, phone_number, license_type, rating)
VALUES
(null,'Nguyen Van An', '0901234567', 'C', 4.8),
(null,'Tran Thi Binh', '0912345678', 'A2', 5.0),
(null,'Le Hoang Nam', '0983456789', 'FC', 4.2),
(null,'Pham Minh Duc', '0354567890', 'B2', 4.9),
(null,'Hoang Quoc Viet', '0775678901', 'C', 4.7);

INSERT INTO Vehicle_Details(vehicle_id, driver_id, license_plate, vehicle_type, max_payload)
VALUES
('101', 1, '29C-123.45', 'Truck', 3500),
('102', 2, '59A-888.88', 'Motorbike', 500),
('103', 3, '15R-999.99', 'Container', 32000),
('104', 4, '30F-111.22', 'Truck', 1500),
('105', 5, '43C-444.55', 'Truck', 5000);

INSERT INTO Shipments(shipment_id, product_name, actual_weight, shipment_value, shipment_status)
VALUES
('5001', 'Smart TV Samsung 55 inch', 25.5, 15000000, 'In Transit'),
('5002', 'Laptop Dell XPS', 2.0, 35000000, 'Delivered'),
('5003', 'May nen khi cong nghiep', 450.0, 120000000, 'In Transit'),
('5004', 'Thung trai cay nhap khau', 115.0, 2500000, 'Returned'),
('5005', 'May giat LG Inverter', 70.0, 9500000, 'In Transit');

INSERT INTO Delivery_Orders(order_id, shipment_id, driver_id, vehicle_id, assigned_time, shipping_fee, order_status)
VALUES
('9001', '5001', 1, '101', '2024-05-20 08:00:00', 2000000, 'Processing'),
('9002', '5002', 2, '102', '2024-05-20 09:30:00', 3500000, 'Finished'),
('9003', '5003', 3, '103', '2024-05-20 10:15:00', 2500000, 'Processing'),
('9004', '5004', 4, '104', '2024-05-21 07:00:00', 1500000, 'Finished'),
('9005', '5005', 5, '105', '2024-05-21 08:45:00', 2500000, 'Pending');

INSERT INTO Delivery_Log(order_id, current_location, log_time, note)
VALUES
(null, '9001', 'Kho tong(Ha Noi)', '2024-05-20 08:15:00', 'Roi kho'),
(null, '9001', 'Tram thu phi Phu Ly', '2024-05-20 10:00:00', 'Dang giao'),
(null, '9002', 'Quan 1, TP.HCM', '2024-05-21 10:30:00', 'Da den diem dich'),
(null, '9003', 'Cang Hai Phong', '2024-05-21 11:00:00', 'Roi kho'),
(null, '9004', 'Kho hoan hang(Da Nang)', '2024-05-21 14:00:00', 'Da nhap kho tra hang');

UPDATE Delivery_Orders
SET shipping_fee = shipping_fee + shipping_fee*0.1 WHERE order_status = 'Finished';

DELETE FROM Delivery_Log WHERE log_time < '2024-05-21';

SELECT license_plate, vehicle_type, max_payload FROM Vehicle_Details WHERE max_payload > 5000 or vehicle_type= 'Container';

SELECT full_name, phon_number FROM Shippers WHERE rating BETWEEN 4.5 AND 5.0 AND phone_number like '090%';

SELECT * FROM Shipments ORDER BY shipment_value DESC LIMIT 2;

SElECT s.full_name , d.shipment_id, sh.product_name, d.shipping_fee, d.assign_time
FROM Delivey_Orders d
INNER JOIN Shipments sh
ON sh.shipment_id = d.shipment_id
INNER JOIN Shippers s
ON s.driver_id = d.driver_id;

SELECT s.driver_id, s.full_name, s.phone_number, s.license_type, s.rating, SUM(d.shipping_fee) 
FROM Delivery_Orders d
INNER JOIN Shippers s
ON s.driver_id = d.driver_id
WHERE d.shipping_fee > 3000000;

SELECT * FROM Shippers WHERE MAX(rating);



