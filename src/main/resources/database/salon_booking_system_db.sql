CREATE DATABASE IF NOT EXISTS `salon_booking_system_db`
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

USE `salon_booking_system_db`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `Review`;
DROP TABLE IF EXISTS `Payment`;
DROP TABLE IF EXISTS `Wishlist`;
DROP TABLE IF EXISTS `Staff_Service`;
DROP TABLE IF EXISTS `Booking`;
DROP TABLE IF EXISTS `Service`;
DROP TABLE IF EXISTS `Staff`;
DROP TABLE IF EXISTS `Category`;
DROP TABLE IF EXISTS `User`;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `User` (
    `UserID` INT NOT NULL AUTO_INCREMENT,
    `UserName` VARCHAR(100) NOT NULL,
    `UserEmail` VARCHAR(120) NOT NULL,
    `UserPhone` VARCHAR(20) NOT NULL,
    `UserPassword` VARCHAR(255) NOT NULL,
    `UserRole` ENUM('ADMIN', 'CUSTOMER') NOT NULL DEFAULT 'CUSTOMER',
    PRIMARY KEY (`UserID`),
    UNIQUE KEY `uq_user_email` (`UserEmail`),
    UNIQUE KEY `uq_user_phone` (`UserPhone`),
    KEY `idx_user_search` (`UserName`, `UserEmail`, `UserPhone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Category` (
    `CategoryID` INT NOT NULL AUTO_INCREMENT,
    `CategoryName` VARCHAR(80) NOT NULL,
    PRIMARY KEY (`CategoryID`),
    UNIQUE KEY `uq_category_name` (`CategoryName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Service` (
    `ServiceID` INT NOT NULL AUTO_INCREMENT,
    `ServiceName` VARCHAR(120) NOT NULL,
    `ServicePrice` DECIMAL(10, 2) NOT NULL,
    `ServiceDuration` INT NOT NULL,
    `CategoryID` INT NOT NULL,
    PRIMARY KEY (`ServiceID`),
    KEY `idx_service_name` (`ServiceName`),
    KEY `idx_service_category` (`CategoryID`),
    CONSTRAINT `fk_service_category`
        FOREIGN KEY (`CategoryID`) REFERENCES `Category` (`CategoryID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Staff` (
    `StaffID` INT NOT NULL AUTO_INCREMENT,
    `StaffName` VARCHAR(100) NOT NULL,
    `StaffSpecialization` VARCHAR(120) NOT NULL,
    `StaffPhone` VARCHAR(20) NOT NULL,
    PRIMARY KEY (`StaffID`),
    UNIQUE KEY `uq_staff_phone` (`StaffPhone`),
    KEY `idx_staff_specialization` (`StaffSpecialization`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Staff_Service` (
    `StaffID` INT NOT NULL,
    `ServiceID` INT NOT NULL,
    PRIMARY KEY (`StaffID`, `ServiceID`),
    KEY `idx_staff_service_service` (`ServiceID`),
    CONSTRAINT `fk_staff_service_staff`
        FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT `fk_staff_service_service`
        FOREIGN KEY (`ServiceID`) REFERENCES `Service` (`ServiceID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Booking` (
    `BookingID` INT NOT NULL AUTO_INCREMENT,
    `UserID` INT NOT NULL,
    `ServiceID` INT NOT NULL,
    `StaffID` INT NULL,
    `BookingDate` DATE NOT NULL,
    `BookingTime` TIME NOT NULL,
    `BookingStatus` ENUM('PENDING', 'CONFIRMED', 'COMPLETED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
    PRIMARY KEY (`BookingID`),
    KEY `idx_booking_user` (`UserID`),
    KEY `idx_booking_service` (`ServiceID`),
    KEY `idx_booking_staff` (`StaffID`),
    KEY `idx_booking_date` (`BookingDate`),
    KEY `idx_booking_status` (`BookingStatus`),
    KEY `idx_booking_date_status` (`BookingDate`, `BookingStatus`),
    KEY `idx_booking_user_date` (`UserID`, `BookingDate`),
    CONSTRAINT `fk_booking_user`
        FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT `fk_booking_service`
        FOREIGN KEY (`ServiceID`) REFERENCES `Service` (`ServiceID`)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT `fk_booking_staff`
        FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Payment` (
    `PaymentID` INT NOT NULL AUTO_INCREMENT,
    `BookingID` INT NOT NULL,
    `PaymentAmount` DECIMAL(10, 2) NOT NULL,
    `PaymentMethod` ENUM('CASH', 'CARD', 'ONLINE') NOT NULL DEFAULT 'CASH',
    `PaymentStatus` ENUM('PENDING', 'PAID', 'FAILED', 'REFUNDED') NOT NULL DEFAULT 'PENDING',
    PRIMARY KEY (`PaymentID`),
    KEY `idx_payment_booking` (`BookingID`),
    KEY `idx_payment_status` (`PaymentStatus`),
    CONSTRAINT `fk_payment_booking`
        FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Review` (
    `ReviewID` INT NOT NULL AUTO_INCREMENT,
    `BookingID` INT NOT NULL,
    `Rating` TINYINT NOT NULL,
    `Comment` TEXT NULL,
    PRIMARY KEY (`ReviewID`),
    UNIQUE KEY `uq_review_booking` (`BookingID`),
    CONSTRAINT `fk_review_booking`
        FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `Wishlist` (
    `UserID` INT NOT NULL,
    `ServiceID` INT NOT NULL,
    PRIMARY KEY (`UserID`, `ServiceID`),
    KEY `idx_wishlist_service` (`ServiceID`),
    CONSTRAINT `fk_wishlist_user`
        FOREIGN KEY (`UserID`) REFERENCES `User` (`UserID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT `fk_wishlist_service`
        FOREIGN KEY (`ServiceID`) REFERENCES `Service` (`ServiceID`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `Category` (`CategoryName`) VALUES
('Hair'),
('Makeup'),
('Nails');

INSERT INTO `Service` (`ServiceName`, `ServicePrice`, `ServiceDuration`, `CategoryID`) VALUES
('Classic Hair Cut', 1500.00, 60, 1),
('Hair Spa Treatment', 2800.00, 90, 1),
('Bridal Makeup', 12000.00, 180, 2),
('Party Makeup', 4500.00, 90, 2),
('Classic Manicure', 1800.00, 60, 3),
('Gel Nail Art', 3500.00, 90, 3);

INSERT INTO `Staff` (`StaffName`, `StaffSpecialization`, `StaffPhone`) VALUES
('Aarati Shrestha', 'Hair Specialist', '9800000001'),
('Mina Gurung', 'Makeup Artist', '9800000002'),
('Sonia Thapa', 'Nail Technician', '9800000003'),
('Priya Karki', 'Hair and Makeup', '9800000004');

INSERT INTO `Staff_Service` (`StaffID`, `ServiceID`) VALUES
(1, 1), (1, 2),
(2, 3), (2, 4),
(3, 5), (3, 6),
(4, 1), (4, 3), (4, 4);

INSERT INTO `User` (`UserName`, `UserEmail`, `UserPhone`, `UserPassword`, `UserRole`) VALUES
('Shringar Admin', 'admin@shringar.com', '9800000000', '$2a$10$O5uVyQYkGHbvTfFsxK0cGeYocwZTAsyiB7bTiM7NqzoCnH8ee749y', 'ADMIN');
