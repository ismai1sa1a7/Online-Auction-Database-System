# Online Auction Database System

A SQL Server database project designed to manage an online auction platform, including sellers, bidders, items, auctions, bids, and payments.

## Project Overview

The Online Auction Database System provides a structured relational database for managing the main operations of an online auction platform.

It organizes auction-related data and maintains data integrity through primary keys, foreign keys, unique constraints, check constraints, and default values.

## Database Tables

The database consists of six main tables:

- **Sellers:** Stores seller information.
- **Bidders:** Stores bidder information.
- **Items:** Stores items listed for auction.
- **Auctions:** Manages auction details, timing, and status.
- **Bids:** Records bidder offers and bid timestamps.
- **Payments:** Stores payment information related to auctions.

## Technologies Used

- Microsoft SQL Server
- SQL
- Relational Database Design
- Entity Relationship Diagram (ERD)

## Project Structure

### Phase 1 – Database Design and Creation
- Database creation.
- Table creation and relationships.
- Primary and foreign keys.
- Constraints and default values.
- ERD and relational mapping.

### Phase 2 – SQL Implementation
- SQL scripts for database operations and queries.

## Database Design

The project includes:
- Entity Relationship Diagram (ERD).
- Relational Schema Mapping.
- SQL scripts for creating and managing the database.

## How to Run

1. Open SQL Server Management Studio (SSMS).
2. Execute the Phase 1 scripts in the following order:
   - `1_CreateDatabase.sql`
   - `2_Sellers_Bidders_Items.sql`
   - `3_Auctions_Bids_Payments.sql`
3. Execute the Phase 2 script:
   - `Phase2_OnlineAuctionDB.sql`

## Author

**Ismail Salah Dardir**

Computer Science & Artificial Intelligence Student  
Helwan University
