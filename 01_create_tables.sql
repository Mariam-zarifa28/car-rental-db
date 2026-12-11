DROP DATABASE IF EXISTS car_rental;
CREATE DATABASE car_rental;
USE car_rental;


CREATE TABLE Office (
    office_id INT AUTO_INCREMENT PRIMARY KEY,
    name      VARCHAR(80) NOT NULL,
    city      VARCHAR(60) NOT NULL,
    country   VARCHAR(60) NOT NULL
);

CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    phone       VARCHAR(25),
    country     VARCHAR(60),
    license_no  VARCHAR(30)  NOT NULL UNIQUE
);

CREATE TABLE Car (
    car_id       INT AUTO_INCREMENT PRIMARY KEY,
    plate_id     VARCHAR(20) NOT NULL UNIQUE,
    brand        VARCHAR(50) NOT NULL,
    model        VARCHAR(50) NOT NULL,
    model_year   SMALLINT    NOT NULL,
    color        VARCHAR(30),
    category     VARCHAR(20) NOT NULL,
    transmission VARCHAR(20) NOT NULL,
    fuel_type    VARCHAR(20) NOT NULL,
    seats        TINYINT     NOT NULL,
    daily_rate   DECIMAL(8,2) NOT NULL,
    status       ENUM('Active','Rented','Out of Service') NOT NULL DEFAULT 'Active',
    office_id    INT NOT NULL,
    FOREIGN KEY (office_id) REFERENCES Office(office_id)
);

CREATE TABLE Maintenance (
    maint_id   INT AUTO_INCREMENT PRIMARY KEY,
    car_id     INT  NOT NULL,
    start_date DATE NOT NULL,
    end_date   DATE NULL,
    FOREIGN KEY (car_id) REFERENCES Car(car_id)
);

CREATE TABLE Reservation (
    reservation_id   INT AUTO_INCREMENT PRIMARY KEY,
    customer_id      INT  NOT NULL,
    car_id           INT  NOT NULL,
    pickup_office_id INT  NOT NULL,
    return_office_id INT  NOT NULL,
    start_date       DATE NOT NULL,
    end_date         DATE NOT NULL,
    status           ENUM('Reserved','Picked Up','Returned','Cancelled') NOT NULL DEFAULT 'Reserved',
    total_amount     DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id)      REFERENCES Customer(customer_id),
    FOREIGN KEY (car_id)           REFERENCES Car(car_id),
    FOREIGN KEY (pickup_office_id) REFERENCES Office(office_id),
    FOREIGN KEY (return_office_id) REFERENCES Office(office_id)
);

CREATE TABLE Payment (
    payment_id     INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    amount         DECIMAL(10,2) NOT NULL,
    payment_date   DATETIME DEFAULT CURRENT_TIMESTAMP,
    method         VARCHAR(20) NOT NULL,
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);