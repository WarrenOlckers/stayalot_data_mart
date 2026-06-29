# Stayalot Database

## Overview

Stayalot is an Airbnb-style accommodation booking platform based in South Africa. The database manages the full lifecycle of short-term accommodation rentals, including hosts, clients, listings, bookings, payments, and ratings.

All accommodations are located across South Africa's nine provinces, with pricing in South African Rand (ZAR).

---

## What the Database Represents

### Users
Every person on the platform has a user account with a username and password. Users are classified as either a **Host** or a **Client**.

### Hosts
Hosts list accommodations on the platform. Each host has:
- Personal details (name, surname, contact number)
- Private info (email, South African ID number)
- Language(s) spoken
- Banking details for receiving payouts

### Clients
Clients browse and book accommodations. Each client has:
- Personal details (name, surname)
- Private info (contact number, email, passport number or SA ID)

### Accommodations
Each accommodation belongs to one host and includes:
- A description and house rules
- A price per night
- An accommodation type (Hotel Room, Apartment, Room In House, or Flat)
- A physical address and province
- Amenities
- Number of beds

### Bookings
A booking links a client to an accommodation with a start date, end date, price per night, and total cost.

### Payments
Each booking has a corresponding payment record tracking whether the payment is Complete or Incomplete.

### Host Payment Status
Tracks whether Stayalot has paid out the host for a completed booking.

### Ratings
- Clients can rate accommodations (1–5)
- Clients can rate hosts (1–5)
- Hosts can rate clients (1–5)

---

## Files

| File | Description |
|---|---|
| `stayalot_schema_fixed.sql` | Creates the database and all tables in the correct order |
| `stayalot_data.sql` | Populates all tables with sample data |
| `stayalot_queries.sql` | Four analytical queries demonstrating the database |

---

## Analytical Queries

### Query 1 — Client bookings by accommodation type
Returns each client's name alongside the type of accommodation they booked. Joins the `bookings`, `clients`, and `accommodation_type` tables.

**Use case:** Understand what types of accommodation clients are booking.

### Query 2 — Hosts rated 3 or above, with languages spoken
Returns the name, languages spoken, and rating of all hosts who have received a rating of 3 or higher. Joins the `host`, `user_language`, and `host_rating` tables.

**Use case:** Identify well-rated hosts and the languages they speak, useful for matching clients with hosts who speak their language.

### Query 3 — Completed payments with client names and totals
Returns the client name, booking total, and payment status for all bookings where payment has been completed. Joins the `clients`, `bookings`, and `payments` tables.

**Use case:** Track which clients have fully paid for their bookings.

### Query 4 — Host name, province, and accommodation type
Returns each host's name, the province their accommodation is located in, and the accommodation type. Joins the `host`, `accommodation`, `accommodation_address`, `province`, and `accommodation_type` tables.

**Use case:** Get a geographic and categorical overview of all listings on the platform.

---

## Installation Guide

### Requirements
- MariaDB (download from mariadb.org/download) or MySQL
- The files from this repository

### Steps

**1. Install MariaDB**
- Run the `.msi` installer
- Set a root password during setup and remember it
- Leave the default port as 3306

**2. Open the MariaDB command line**
- Search for **MySQL Client** in the Start menu
- Enter your root password when prompted

**3. Check for an existing stayalot database**
```sql
SHOW DATABASES;
```
If `stayalot` already exists and you want to replace it, drop it first:
```sql
DROP DATABASE stayalot;
```

**4. Run the schema file**
```sql
SOURCE C:/path/to/stayalot_schema_fixed.sql;
```

**5. Run the data file**
```sql
SOURCE C:/path/to/stayalot_data.sql;
```

**6. Verify the import**
```sql
USE stayalot;
SHOW TABLES;
```
You should see 20 tables listed.

**7. Run the queries (optional)**
```sql
SOURCE C:/path/to/stayalot_queries.sql;
```

### Important Notes
- Always run the **schema file before the data file**
- Use **forward slashes** in file paths, not backslashes
- Replace `C:/path/to/` with the actual folder path where you saved the files
