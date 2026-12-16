# Online Auction Database System

A relational database project built using **Microsoft SQL Server** to manage an online auction platform.

## Project Overview

The system is designed to manage the main operations of an online auction platform, including sellers, bidders, items, auctions, bids, and payments.

The project focuses on relational database design, data integrity, table relationships, and SQL query implementation.

## Database Structure

The database consists of six main tables:

| Table | Description |
|---|---|
| Sellers | Stores seller information |
| Bidders | Stores bidder information |
| Items | Stores items listed for auction |
| Auctions | Manages auction details and status |
| Bids | Records bids placed by bidders |
| Payments | Stores auction payment information |

## Key Features

- Relational database design.
- Primary Keys and Foreign Keys.
- CHECK, UNIQUE, and DEFAULT constraints.
- Data integrity and validation rules.
- SQL queries using JOINs.
- Aggregate functions such as COUNT, SUM, AVG, and MAX.
- GROUP BY and HAVING.
- Views.

## Technologies Used

- Microsoft SQL Server
- SQL
- SQL Server Management Studio (SSMS)
- Entity Relationship Diagram (ERD)

## Project Structure

```text
Online-Auction-Database-System/
│
├── phase1/
│   ├── 1_CreateDatabase.sql
│   ├── 2_Sellers_Bidders_Items.sql
│   ├── 3_Auctions_Bids_Payments.sql
│   ├── ERD.png
│   └── Mapping.jpeg
│
├── phase2/
│   └── Phase2_OnlineAuctionDB.sql
│
└── README.md
```

## Database Design

The project includes:
- Entity Relationship Diagram (ERD).
- Relational Schema Mapping.
- SQL scripts for database creation and implementation.

## How to Run

1. Open SQL Server Management Studio (SSMS).
2. Execute the Phase 1 scripts in order:
   - `phase1/1_CreateDatabase.sql`
   - `phase1/2_Sellers_Bidders_Items.sql`
   - `phase1/3_Auctions_Bids_Payments.sql`
3. Execute the Phase 2 script:
   - `phase2/Phase2_OnlineAuctionDB.sql`

## Author

**Ismail Salah Dardir**

Computer Science & Artificial Intelligence Student  
Helwan University
