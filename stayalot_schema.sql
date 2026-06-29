-- Dumping database structure for stayalot
CREATE DATABASE IF NOT EXISTS `stayalot` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `stayalot`;

-- Dumping structure for table stayalot.user
CREATE TABLE IF NOT EXISTS `user` (
  `UserID` int(11) NOT NULL,
  `Username` varchar(50) DEFAULT NULL,
  `Password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.user_type
CREATE TABLE IF NOT EXISTS `user_type` (
  `UserID` int(11) NOT NULL AUTO_INCREMENT,
  `UserType` enum('Host','Client') NOT NULL DEFAULT 'Client',
  UNIQUE KEY `UserID` (`UserID`),
  CONSTRAINT `UserToUserType` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping structure for table stayalot.user_language
CREATE TABLE IF NOT EXISTS `user_language` (
  `UserID` int(11) DEFAULT NULL,
  `languages` varchar(100) DEFAULT NULL,
  KEY `UserToUserLanguage` (`UserID`),
  CONSTRAINT `UserToUserLanguage` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host
CREATE TABLE IF NOT EXISTS `host` (
  `HostID` int(2) NOT NULL,
  `UserID` int(2) DEFAULT NULL,
  `HostName` varchar(50) NOT NULL DEFAULT '',
  `HostSurname` varchar(50) NOT NULL DEFAULT '',
  `HostContactNr` varchar(15) NOT NULL DEFAULT '',
  PRIMARY KEY (`HostID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `UserID` FOREIGN KEY (`UserID`) REFERENCES `user_type` (`UserID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping structure for table stayalot.clients
CREATE TABLE IF NOT EXISTS `clients` (
  `ClientID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `ClientName` varchar(50) DEFAULT NULL,
  `ClientSurname` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ClientID`),
  KEY `FK_clients_user_type` (`UserID`),
  CONSTRAINT `FK_clients_user_type` FOREIGN KEY (`UserID`) REFERENCES `user_type` (`UserID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.client_private_info
CREATE TABLE IF NOT EXISTS `client_private_info` (
  `ClientID` int(11) NOT NULL DEFAULT 222,
  `ClientContactNr` varchar(15) DEFAULT NULL,
  `ClientEmailAddress` varchar(45) DEFAULT NULL,
  `PassportNumber` varchar(45) DEFAULT NULL COMMENT 'If the client provides SAID then Passport Number is not necessary.',
  `SAID` varchar(13) DEFAULT NULL COMMENT 'If the client provides Passport Number then SAID is not necessary. (Only applicable to non South Africans) ',
  PRIMARY KEY (`ClientID`),
  CONSTRAINT `FK_client_private_info_clients` FOREIGN KEY (`ClientID`) REFERENCES `clients` (`ClientID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.accommodation
CREATE TABLE IF NOT EXISTS `accommodation` (
  `AccommodationID` int(11) NOT NULL,
  `HostID` int(11) DEFAULT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `PricePerNight` float DEFAULT NULL,
  `Rules` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`AccommodationID`),
  KEY `FK1HostToAcc` (`HostID`),
  CONSTRAINT `FK1HostToAcc` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.accommodation_address
CREATE TABLE IF NOT EXISTS `accommodation_address` (
  `AddressID` int(11) NOT NULL,
  `AccommodationID` int(11) DEFAULT NULL,
  `Address` varchar(50) DEFAULT NULL,
  `Neighbourhood` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `PostalCode` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`AddressID`),
  KEY `AddressToAcc` (`AccommodationID`),
  CONSTRAINT `AddressToAcc` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.accommodation_rating
CREATE TABLE IF NOT EXISTS `accommodation_rating` (
  `AccommodationID` int(11) DEFAULT NULL,
  `ClientID` int(11) DEFAULT NULL,
  `AccommodationRating` enum('1','2','3','4','5') DEFAULT '3',
  KEY `AccToAccRating` (`AccommodationID`),
  KEY `ClientToAccRating` (`ClientID`),
  CONSTRAINT `AccToAccRating` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `ClientToAccRating` FOREIGN KEY (`ClientID`) REFERENCES `clients` (`ClientID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.accommodation_type
CREATE TABLE IF NOT EXISTS `accommodation_type` (
  `AccommodationID` int(11) DEFAULT NULL,
  `AccommodationType` enum('Hotel Room','Apartment','Room In House','Flat') DEFAULT NULL,
  KEY `AccToAccType` (`AccommodationID`),
  CONSTRAINT `AccToAccType` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.amenities
CREATE TABLE IF NOT EXISTS `amenities` (
  `AccommodationID` int(11) DEFAULT NULL,
  `Amenities` varchar(500) DEFAULT NULL,
  KEY `AccToAmenities` (`AccommodationID`),
  CONSTRAINT `AccToAmenities` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.number_of_rooms
CREATE TABLE IF NOT EXISTS `number_of_rooms` (
  `AccommodationID` int(11) DEFAULT NULL,
  `NumberOfBeds` int(2) DEFAULT NULL,
  KEY `AccToNumberOfRooms` (`AccommodationID`),
  CONSTRAINT `AccToNumberOfRooms` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.bookings
CREATE TABLE IF NOT EXISTS `bookings` (
  `BookingNr` int(11) NOT NULL,
  `ClientID` int(11) DEFAULT NULL,
  `AccommodationID` int(11) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL,
  `PricePerNight` float DEFAULT NULL,
  `Total` float DEFAULT NULL,
  PRIMARY KEY (`BookingNr`),
  KEY `ClientToBooking` (`ClientID`),
  KEY `AccToBooking` (`AccommodationID`),
  CONSTRAINT `AccToBooking` FOREIGN KEY (`AccommodationID`) REFERENCES `accommodation` (`AccommodationID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `ClientToBooking` FOREIGN KEY (`ClientID`) REFERENCES `clients` (`ClientID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.payments
CREATE TABLE IF NOT EXISTS `payments` (
  `PaymentID` int(11) NOT NULL,
  `BookingNr` int(11) DEFAULT NULL,
  `PaymentStatus` enum('Complete','Incomplete') DEFAULT NULL,
  PRIMARY KEY (`PaymentID`),
  KEY `BookingToPayment` (`BookingNr`),
  CONSTRAINT `BookingToPayment` FOREIGN KEY (`BookingNr`) REFERENCES `bookings` (`BookingNr`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host_banking_details
CREATE TABLE IF NOT EXISTS `host_banking_details` (
  `HostID` int(11) DEFAULT NULL,
  `BankAccountNumber` varchar(13) DEFAULT NULL,
  `TotalAccumulatedIncome(ZAR)` float DEFAULT NULL,
  KEY `FK__hostBank` (`HostID`),
  CONSTRAINT `FK__hostBank` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host_payment_status
CREATE TABLE IF NOT EXISTS `host_payment_status` (
  `PaymentID` int(11) DEFAULT NULL,
  `HostID` int(11) DEFAULT NULL,
  `PaymentComplete` enum('Yes','No') DEFAULT NULL,
  KEY `PaymentToHostPayment` (`PaymentID`),
  KEY `HostToHostPayment` (`HostID`),
  CONSTRAINT `HostToHostPayment` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `PaymentToHostPayment` FOREIGN KEY (`PaymentID`) REFERENCES `payments` (`PaymentID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host_private_info
CREATE TABLE IF NOT EXISTS `host_private_info` (
  `HostID` int(11) DEFAULT NULL,
  `HostEmailAddress` varchar(50) DEFAULT NULL,
  `SAID` varchar(13) DEFAULT NULL,
  KEY `HostToPrivateInfo` (`HostID`),
  CONSTRAINT `HostToPrivateInfo` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host_rating
CREATE TABLE IF NOT EXISTS `host_rating` (
  `HostID` int(11) DEFAULT NULL,
  `ClientID` int(11) DEFAULT NULL,
  `HostRating` enum('1','2','3','4','5') DEFAULT '3',
  KEY `HostToHostRating` (`HostID`),
  KEY `ClientToHostRating` (`ClientID`),
  CONSTRAINT `ClientToHostRating` FOREIGN KEY (`ClientID`) REFERENCES `clients` (`ClientID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `HostToHostRating` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping structure for table stayalot.host_rating_of_client
CREATE TABLE IF NOT EXISTS `host_rating_of_client` (
  `ClientID` int(11) DEFAULT NULL,
  `HostID` int(11) DEFAULT NULL,
  `Rating` enum('1','2','3','4','5') DEFAULT '3',
  KEY `FK__clients` (`ClientID`),
  KEY `FK__host` (`HostID`),
  CONSTRAINT `FK__clients` FOREIGN KEY (`ClientID`) REFERENCES `clients` (`ClientID`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `FK__host` FOREIGN KEY (`HostID`) REFERENCES `host` (`HostID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Where a host rates a client';

-- Dumping structure for table stayalot.province
CREATE TABLE IF NOT EXISTS `province` (
  `AddressID` int(11) DEFAULT NULL,
  `Province` enum('Eastern Cape','Free State','Gauteng','KwaZulu-Natal','Limpopo','Mpumalanga','North West','Northern Cape','Western Cape') DEFAULT 'Gauteng',
  KEY `AddressToProvince` (`AddressID`),
  CONSTRAINT `AddressToProvince` FOREIGN KEY (`AddressID`) REFERENCES `accommodation_address` (`AddressID`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
