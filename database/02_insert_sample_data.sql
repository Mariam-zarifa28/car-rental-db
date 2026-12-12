INSERT INTO Office(name, city, country) VALUES
 ('Alexandria Main', 'Alexandria', 'Egypt'),
 ('Cairo Airport',   'Cairo',      'Egypt'),
 ('Dubai Marina',    'Dubai',      'UAE');

INSERT INTO Customer(first_name, last_name, email, password, phone, country, license_no) VALUES
 ('Omar',  'Hassan',  'omar@mail.com',  SHA2('pass1',256), '+201001110001', 'Egypt', 'DL-1001'),
 ('Sara',  'Ali',     'sara@mail.com',  SHA2('pass2',256), '+201001110002', 'Egypt', 'DL-1002'),
 ('John',  'Smith',   'john@mail.com',  SHA2('pass3',256), '+447700900003', 'UK',    'DL-2001'),
 ('Layla', 'Mansour', 'layla@mail.com', SHA2('pass4',256), '+971500000004', 'UAE',   'DL-3001'),
 ('Karim', 'Nabil',   'karim@mail.com', SHA2('pass5',256), '+201001110005', 'Egypt', 'DL-1003');

INSERT INTO Car(plate_id, brand, model, model_year, color, category, transmission, fuel_type, seats, daily_rate, status, office_id) VALUES
 ('ABC-1234', 'Toyota',  'Corolla',      2022, 'White',  'Compact', 'Automatic', 'Petrol',   5,  45, 'Active',         1),
 ('EGY-5521', 'Hyundai', 'Accent',       2021, 'Silver', 'Economy', 'Manual',    'Petrol',   5,  30, 'Rented',         1),
 ('CAI-7788', 'Kia',     'Sportage',     2023, 'Black',  'SUV',     'Automatic', 'Petrol',   5,  70, 'Active',         2),
 ('CAI-9012', 'Nissan',  'Sunny',        2020, 'Blue',   'Economy', 'Manual',    'Petrol',   5,  28, 'Active',         2),
 ('DXB-3300', 'BMW',     '520i',         2023, 'Black',  'Luxury',  'Automatic', 'Petrol',   5, 150, 'Active',         3),
 ('DXB-4411', 'Toyota',  'Land Cruiser', 2022, 'White',  'SUV',     'Automatic', 'Diesel',   7, 190, 'Rented',         3),
 ('DXB-1020', 'Tesla',   'Model 3',      2023, 'Red',    'Compact', 'Automatic', 'Electric', 5, 110, 'Active',         3),
 ('CAI-2045', 'Ford',    'Transit',      2021, 'White',  'Van',     'Manual',    'Diesel',   9,  95, 'Out of Service', 2);

INSERT INTO Maintenance(car_id, start_date, end_date) VALUES
 (4, '2026-11-10', '2026-11-15'),
 (8, '2026-12-01', '2026-12-05');

INSERT INTO Reservation(customer_id, car_id, pickup_office_id, return_office_id, start_date, end_date, status, total_amount) VALUES
 (1, 1, 1, 1, '2026-11-02', '2026-11-05', 'Returned',  180),
 (2, 3, 2, 2, '2026-11-10', '2026-11-12', 'Returned',  210),
 (3, 5, 3, 3, '2026-11-20', '2026-11-24', 'Returned',  750),
 (4, 2, 1, 1, '2026-12-05', '2026-12-12', 'Picked Up', 240),
 (5, 6, 3, 3, '2026-12-09', '2026-12-13', 'Picked Up', 950),
 (2, 4, 2, 2, '2026-12-15', '2026-12-18', 'Reserved',  112),
 (3, 1, 1, 1, '2026-12-11', '2026-12-14', 'Reserved',  180),
 (1, 7, 3, 3, '2026-12-01', '2026-12-04', 'Cancelled', 440);

INSERT INTO Payment(reservation_id, amount, payment_date, method) VALUES
 (1, 180, '2026-11-02 09:50', 'Card'),
 (2, 100, '2026-11-10 10:00', 'Cash'),
 (2, 110, '2026-11-12 16:00', 'Card'),
 (3, 750, '2026-11-20 11:00', 'Card'),
 (4, 240, '2026-12-05 09:10', 'Cash'),
 (5, 500, '2026-12-09 14:00', 'Card'),
 (6,  50, '2026-12-10 13:00', 'Online'),
 (7, 180, '2026-12-10 15:30', 'Card');
