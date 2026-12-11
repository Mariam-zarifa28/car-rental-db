SELECT r.reservation_id, r.start_date, r.end_date, r.status, r.total_amount,
       cu.customer_id, cu.first_name, cu.last_name, cu.email, cu.phone, cu.country, cu.license_no,
       c.car_id, c.plate_id, c.brand, c.model, c.model_year, c.color, c.category,
       c.transmission, c.fuel_type, c.seats, c.daily_rate
FROM Reservation r
JOIN Customer cu ON cu.customer_id = r.customer_id
JOIN Car c       ON c.car_id       = r.car_id
WHERE r.start_date <= '2026-12-15' AND r.end_date >= '2026-12-01'
ORDER BY r.start_date;


SELECT c.car_id, c.plate_id, c.brand, c.model,
    CASE
        WHEN EXISTS (SELECT 1 FROM Maintenance m
                     WHERE m.car_id = c.car_id AND m.start_date <= '2026-12-11'
                       AND (m.end_date IS NULL OR m.end_date > '2026-12-11'))
            THEN 'Out of Service'
        WHEN EXISTS (SELECT 1 FROM Reservation r
                     WHERE r.car_id = c.car_id AND r.status IN ('Picked Up','Returned')
                       AND '2026-12-11' BETWEEN r.start_date AND r.end_date)
            THEN 'Rented'
        WHEN EXISTS (SELECT 1 FROM Reservation r
                     WHERE r.car_id = c.car_id AND r.status = 'Reserved'
                       AND '2026-12-11' BETWEEN r.start_date AND r.end_date)
            THEN 'Reserved'
        ELSE 'Active'
    END AS status_on_day
FROM Car c
ORDER BY c.car_id;


SELECT cu.customer_id, cu.first_name, cu.last_name, cu.email, cu.phone, cu.country,
       r.reservation_id, r.start_date, r.end_date, r.status, r.total_amount,
       c.model, c.plate_id
FROM Customer cu
JOIN Reservation r ON r.customer_id = cu.customer_id
JOIN Car c         ON c.car_id      = r.car_id
WHERE cu.customer_id = 1
ORDER BY r.start_date;


SELECT DATE(payment_date) AS pay_day, COUNT(*) AS payments_count, SUM(amount) AS total_amount
FROM Payment
WHERE DATE(payment_date) BETWEEN '2026-11-01' AND '2026-12-11'
GROUP BY DATE(payment_date)
ORDER BY pay_day;
