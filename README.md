# 🎬 Cinema Management System

A **web-based Cinema Management System** developed using **ASP.NET Web Forms, C#, and Oracle Database**.
The system is designed to manage movie screenings, theaters, halls, bookings, tickets, and provide analytical reports through a dashboard.

This project was developed as part of a **Database Systems coursework project**.

---

# 📌 Project Overview

The **Cinema Management System** simulates the operations of a modern cinema platform.
It allows administrators to manage movies, users, theaters, halls, showtimes, and ticket bookings while ensuring **data integrity, relational database design, and analytical reporting**.

The system also includes **visual analytics dashboards** that help analyze movie popularity and genre distribution.

---

# ⚙️ Technologies Used

### Backend

* ASP.NET Web Forms
* C#

### Database

* Oracle Database
* Oracle SQL
* Oracle Managed Data Access

### Frontend

* HTML
* CSS
* JavaScript

### Visualization

* Chart.js

### Tools

* Visual Studio
* Oracle SQL Developer
* GitHub

---

# 🗄 Database Design

The system is built using a **relational database model** following **Third Normal Form (3NF)** to eliminate redundancy and maintain data integrity.

### Main Tables

| Table        | Description                    |
| ------------ | ------------------------------ |
| USER_DETAILS | Stores user information        |
| MOVIE        | Stores movie details           |
| THEATER      | Stores theater information     |
| HALL         | Stores cinema hall information |
| SEAT         | Stores seat information        |
| SHOWTIME     | Stores movie show schedules    |
| BOOKING      | Stores booking transactions    |
| TICKET       | Stores ticket details          |

### Key Relationships

```
THEATER → HALL → SEAT
MOVIE → SHOWTIME → BOOKING → TICKET
USER → BOOKING
```

Foreign key constraints ensure **referential integrity across the system**.

---

# ✨ System Features

### 🎥 Movie Management

* Add, update, delete movies
* Manage language, genre, duration, and release date

### 👤 User Management

* Store user details
* Maintain booking history

### 🏢 Theater & Hall Management

* Manage multiple theaters
* Configure halls and capacities

### 🪑 Seat Management

* Unique seat numbering per hall
* Prevent duplicate seat booking

### 🎟 Ticket Booking System

* Create bookings for users
* Assign seats to tickets
* Manage ticket status (Paid, Reserved, Cancelled)

### ⏱ Automatic Booking Cancellation

Bookings initially start as **Pending**.
If payment is not completed within **1 hour**, the booking is automatically cancelled.

### 💰 Holiday and New Release Pricing

Showtimes support dynamic pricing using flags:

```
IS_HOLIDAY
IS_NEW_RELEASE
```

---

# 📊 Reports and Analytics

The system includes analytical reports and dashboards.

### Reports

* User Ticket Report
* Theater Movie Report
* Movie Occupancy Report

### Visual Dashboard

Charts are generated using **Chart.js**:

* 📊 Tickets Sold Per Movie (Bar Chart)
* 🥧 Movies by Genre (Pie Chart)

These charts help analyze movie popularity and distribution.

---

# 🧪 Testing

The system includes functional testing to verify:

* Database constraints
* Primary key validation
* Foreign key relationships
* Booking and ticket operations
* Report query correctness

---

# 🗂 SQL Script

The repository contains a **complete SQL script** that includes:

* Database user creation
* Table creation
* Constraints
* Sample data insertion
* Query examples

This script allows the database to be recreated easily.

---

# 🚀 How to Run the Project

### 1️⃣ Clone the repository

```bash
git clone https://github.com/yourusername/cinema-management-system.git
```

### 2️⃣ Setup the database

Run the provided SQL script in **Oracle SQL Developer**.

```
cinema_database.sql
```

This will create all tables and insert sample data.

---

### 3️⃣ Open the project

Open the solution file in **Visual Studio**.

---

### 4️⃣ Configure database connection

Update the connection string in **Web.config**:

```xml
<connectionStrings>
    <add name="MyOracleConnection"
         connectionString="DATA SOURCE=localhost:1521/XE;USER ID=xxxxx;PASSWORD=xxxxx"
         providerName="Oracle.ManagedDataAccess.Client"/>
</connectionStrings>
```

---

### 5️⃣ Run the application

Press **Start (F5)** in Visual Studio.

---

# 📸 System Modules

The system contains the following main modules:

* Dashboard
* User Management
* Movie Management
* Theater & Hall Management
* Showtime Management
* Ticket Management
* Reports and Analytics

---

# 📚 Academic Purpose

This project was developed as part of a **Database Systems coursework assignment** to demonstrate:

* Relational database design
* SQL queries and joins
* Database constraints
* Web application development
* Data visualization
* Database-driven application architecture

---

# 👨‍💻 Author

**Muskan Aryal**

Database Systems Coursework Project
Cinema Management System

---
