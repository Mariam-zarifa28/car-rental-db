INSERT INTO Car(plate_id, brand, model, model_year, color, category, transmission, fuel_type, seats, daily_rate, office_id)
VALUES ('ALX-9999', 'Honda', 'Civic', 2024, 'Blue', 'Compact', 'Automatic', 'Petrol', 5, 60, 1);


UPDATE Car SET status = 'Out of Service' WHERE car_id = 9;
INSERT INTO Maintenance(car_id, start_date) VALUES (9, CURDATE());


UPDATE Car SET status = 'Active' WHERE car_id = 9;
UPDATE Maintenance SET end_date = CURDATE() WHERE car_id = 9 AND end_date IS NULL;


INSERT INTO Customer(first_name, last_name, email, password, phone, country, license_no)
VALUES ('Mona', 'Saeed', 'mona@mail.com', SHA2('secret9', 256), '+201001110009', 'Egypt', 'DL-1005');


SELECT c.car_id, c.plate_id, c.brand, c.model, c.model_year, c.color, c.category,
       c.transmission, c.fuel_type, c.seats, c.daily_rate, o.name AS office, o.city
FROM Car c
JOIN Office o ON o.office_id = c.office_id
WHERE c.status <> 'Out of Service'
  AND c.category     = 'SUV'
  AND c.transmission = 'Automatic'
  AND c.seats       >= 5
  AND c.daily_rate  <= 100
  AND c.brand      = 'Kia'
 AND c.model      = 'Sportage'
 AND c.model_year = 2023
 AND c.color      = 'Black'
AND c.fuel_type  = 'Petrol'
  AND NOT EXISTS (            
        SELECT 1 FROM Reservation r
        WHERE r.car_id = c.car_id
          AND r.status IN ('Reserved','Picked Up')
          AND '2027-01-10' <= r.end_date AND '2027-01-12' >= r.start_date)
  AND NOT EXISTS (            
        SELECT 1 FROM Maintenance m
        WHERE m.car_id = c.car_id
          AND m.start_date <= '2027-01-12'
          AND (m.end_date IS NULL OR m.end_date >= '2027-01-10'))
ORDER BY c.daily_rate;


INSERT INTO Reservation(customer_id, car_id, pickup_office_id, return_office_id, start_date, end_date, total_amount)
SELECT 6, 3, 2, 2, '2027-01-10', '2027-01-12',
       (DATEDIFF('2027-01-12', '2027-01-10') + 1) * daily_rate
FROM Car c
WHERE c.car_id = 3
  AND c.status <> 'Out of Service'
  AND NOT EXISTS (SELECT 1 FROM Reservation r
                  WHERE r.car_id = c.car_id AND r.status IN ('Reserved','Picked Up')
                    AND '2027-01-10' <= r.end_date AND '2027-01-12' >= r.start_date)
  AND NOT EXISTS (SELECT 1 FROM Maintenance m
                  WHERE m.car_id = c.car_id AND m.start_date <= '2027-01-12'
                    AND (m.end_date IS NULL OR m.end_date >= '2027-01-10'));


INSERT INTO Payment(reservation_id, amount, method) VALUES (9, 100, 'Cash');


UPDATE Reservation SET status = 'Picked Up' WHERE reservation_id = 9;
UPDATE Car         SET status = 'Rented'    WHERE car_id = 3;


UPDATE Reservation SET status = 'Returned', return_office_id = 1 WHERE reservation_id = 9;
UPDATE Car         SET status = 'Active',   office_id = 1        WHERE car_id = 3;


INSERT INTO Payment(reservation_id, amount, method) VALUES (9, 110, 'Card');


INSERT INTO Reservation(customer_id, car_id, pickup_office_id, return_office_id, start_date, end_date, total_amount)
SELECT 6, 7, 3, 3, '2027-02-01', '2027-02-02',
       (DATEDIFF('2027-02-02', '2027-02-01') + 1) * daily_rate
FROM Car c
WHERE c.car_id = 7
  AND c.status <> 'Out of Service'
  AND NOT EXISTS (SELECT 1 FROM Reservation r
                  WHERE r.car_id = c.car_id AND r.status IN ('Reserved','Picked Up')
                    AND '2027-02-01' <= r.end_date AND '2027-02-02' >= r.start_date)
  AND NOT EXISTS (SELECT 1 FROM Maintenance m
                  WHERE m.car_id = c.car_id AND m.start_date <= '2027-02-02'
                    AND (m.end_date IS NULL OR m.end_date >= '2027-02-01'));

UPDATE Reservation SET status = 'Cancelled' WHERE reservation_id = 10 AND status = 'Reserved';
