-- Stayalot Analytical Queries
-- Database: stayalot
-- These queries demonstrate multi-table joins and filtering across the stayalot schema.

USE `stayalot`;

-- ============================================================
-- Query 1: Client bookings by accommodation type
-- Returns each client's name and the type of accommodation
-- they booked, by joining bookings, clients, and accommodation_type.
-- ============================================================

SELECT
    clients.ClientName,
    accommodation_type.AccommodationType
FROM bookings
INNER JOIN clients
    ON clients.ClientID = bookings.ClientID
INNER JOIN accommodation_type
    ON accommodation_type.AccommodationID = bookings.AccommodationID;


-- ============================================================
-- Query 2: Hosts with a rating of 3 or above, with languages spoken
-- Returns host name, languages spoken, and their rating,
-- filtered to hosts rated 3 or higher using a parent-child
-- relationship across host, user_language, and host_rating.
-- ============================================================

SELECT
    host.HostName,
    user_language.languages,
    host_rating.HostRating
FROM user_language, host, host_rating
WHERE host.UserID = user_language.UserID
    AND host.HostID = host_rating.HostID
    AND host_rating.HostRating >= '3';


-- ============================================================
-- Query 3: Completed payments with client names and totals
-- Returns the client name, payment total, and payment status
-- for all bookings where the payment has been completed,
-- joining clients, bookings, and payments.
-- ============================================================

SELECT
    clients.ClientName,
    bookings.Total,
    payments.PaymentStatus
FROM clients, bookings, payments
WHERE clients.ClientID = bookings.ClientID
    AND bookings.BookingNr = payments.BookingNr
    AND payments.PaymentStatus = 'Complete';


-- ============================================================
-- Query 4: Host name, province, and accommodation type
-- Returns each host's name, the province their accommodation
-- is in, and the type of accommodation, using a parent-child
-- relationship across host, accommodation, accommodation_address,
-- province, and accommodation_type.
-- ============================================================

SELECT
    host.HostName,
    province.Province,
    accommodation_type.AccommodationType
FROM host, province, accommodation_type, accommodation, accommodation_address
WHERE host.HostID = accommodation.HostID
    AND accommodation.AccommodationID = accommodation_address.AccommodationID
    AND accommodation_address.AddressID = province.AddressID
    AND accommodation.AccommodationID = accommodation_type.AccommodationID;

