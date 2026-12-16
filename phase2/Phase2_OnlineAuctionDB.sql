USE OnlineAuctionDB;
GO

-- PART 0 - RESET (optional): empties the tables so the script can run again
DROP TABLE IF EXISTS Bids_Copy;
GO

DELETE FROM Payments;
DELETE FROM Bids;
DELETE FROM Auctions;
DELETE FROM Items;
DELETE FROM Bidders;
DELETE FROM Sellers;
GO

DBCC CHECKIDENT ('Payments', RESEED, 0);
DBCC CHECKIDENT ('Bids',     RESEED, 0);
DBCC CHECKIDENT ('Auctions', RESEED, 0);
DBCC CHECKIDENT ('Items',    RESEED, 0);
DBCC CHECKIDENT ('Bidders',  RESEED, 0);
DBCC CHECKIDENT ('Sellers',  RESEED, 0);
GO
-- PART 1 - MODIFY DATA (INSERT, UPDATE, MODIFY DATA (insert, update, delet, truncate

INSERT INTO Sellers (FullName, Email, Phone, JoinDate)
VALUES
('Ahmed Hassan', 'ahmed.hassan@gmail.com', '01012345678', '2025-01-10'),
('Mohamed Ali',  'mohamed.ali@gmail.com',  '01222222232', '2025-02-01'),
('khaled Emad',  'khaled.emad@gmail.com',  '01113333333', '2025-02-12'),
('Ahmed Salah',  'ahmed.salah@gmail.com',  '01111112222', '2025-03-20'),
('Wael Salah',   'wael.salah@gmail.com',   '01111332222', '2025-03-22');

INSERT INTO Sellers (FullName, Email, Phone)
VALUES ('Eslam Salah', 'eslam.salah@gmail.com', '01551112222');

SELECT * FROM Sellers;

-- Bidders (parent
INSERT INTO Bidders (FullName, Email, Phone, JoinDate)
VALUES
('Youssef Ali',    'youssef.ali@gmail.com',    '01011110001', '2025-01-10'),
('Ahmed Mohamed',  'ahmed.mohamed@gmail.com',  '01012345688', '2025-01-20'),
('khaled Youssef', 'khaled.youssef@gmail.com', '01113222333', '2025-02-12'),
('Wael Mohamed',   'wael.mohamed@gmail.com',   '01151332222', '2025-03-22'),
('Mohamed Hassan', 'mohamed.hassan@gmail.com', '01229992232', '2025-04-01'),
('Dina Ashraf',    'dina.ashraf@gmail.com',    '01011110006', '2025-06-01'),
('Test Bidder',    'test.bidder@gmail.com',    '01011110007', '2025-06-10');

SELECT * FROM Bidders;

-- Items (child of Sellers
INSERT INTO Items (SellerID, ItemName, Description, ItemCondition, StartPrice)
VALUES
(1, 'iPhone 13',       '128GB, black, battery 88%',       'Used',        12000.00),
(1, 'Laptop Dell XPS', 'Core i7, 16GB RAM',               'Refurbished', 18000.00),
(2, 'Gold Necklace',   '21 karat, 30 grams',              'New',         25000.00),
(2, 'Antique Vase',    NULL,                              'Used',         3000.00),
(3, 'PlayStation 5',   'Disc edition with 2 controllers', 'New',         20000.00),
(3, 'Mountain Bike',   '27.5 inch, 21 gears',             'Used',         5000.00),
(4, 'Canon Camera',    'EOS 90D with 18-55mm lens',       'Refurbished',  9000.00),
(5, 'Samsung TV 55',   '4K Smart TV',                     'New',         15000.00);

SELECT * FROM Items;

-- Auctions (child 
INSERT INTO Auctions (ItemID, StartTime, EndTime, Status)
VALUES
(1, '2026-11-01T08:00:00', '2026-11-05T20:00:00', 'Closed'),
(2, '2026-11-02T09:00:00', '2026-11-06T21:00:00', 'Closed'),
(3, '2026-11-03T10:00:00', '2026-11-08T22:00:00', 'Closed'),
(4, '2026-11-05T11:00:00', '2026-11-10T23:00:00', 'Closed'),
(5, '2026-11-10T08:00:00', '2026-11-20T20:00:00', 'Closed'),
(6, '2026-12-01T09:00:00', '2026-12-15T21:00:00', 'Active');

INSERT INTO Auctions (ItemID, StartTime, EndTime)
VALUES (7, '2026-12-03T10:00:00', '2026-12-20T22:00:00');

SELECT * FROM Auctions;

-- Bids (child 
INSERT INTO Bids (AuctionID, BidderID, BidAmount, BidTime)
VALUES
(1, 1, 12500.00, '2026-11-01T10:15:00'),
(1, 2, 13000.00, '2026-11-02T14:30:00'),
(1, 3, 13500.00, '2026-11-04T09:45:00'),
(2, 2, 18500.00, '2026-11-02T12:00:00'),
(2, 4, 19000.00, '2026-11-05T18:20:00'),
(3, 1, 25500.00, '2026-11-03T13:10:00'),
(3, 5, 26000.00, '2026-11-05T16:40:00'),
(3, 3, 27000.00, '2026-11-07T20:05:00'),
(4, 4,  3200.00, '2026-11-06T09:30:00'),
(4, 2,  3500.00, '2026-11-09T19:15:00'),
(5, 5, 20500.00, '2026-11-12T11:00:00'),
(5, 1, 21000.00, '2026-11-18T15:30:00'),
(6, 2,  5200.00, '2026-12-02T10:00:00'),
(6, 3,  5400.00, '2026-12-03T17:25:00'),
(7, 1,  9300.00, '2026-12-04T12:40:00');

SELECT * FROM Bids;

-- Payments (child 
INSERT INTO Payments (AuctionID, BidderID, Amount, PaymentDate, Method)
VALUES
(1, 3, 13500.00, '2026-11-06', 'Card'),
(2, 4, 19000.00, '2026-11-07', 'Cash'),
(3, 3, 27000.00, '2026-11-09', 'Wallet'),
(4, 2,  3500.00, '2026-11-11', 'Cash'),
(5, 1, 21000.00, '2026-11-21', 'Card');

SELECT * FROM Payments;

SELECT 'Sellers'  AS TableName, COUNT(*) AS Total FROM Sellers
UNION ALL SELECT 'Bidders',  COUNT(*) FROM Bidders
UNION ALL SELECT 'Items',    COUNT(*) FROM Items
UNION ALL SELECT 'Auctions', COUNT(*) FROM Auctions
UNION ALL SELECT 'Bids',     COUNT(*) FROM Bids
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments;

GO

-- 1.2 UPDATE (each one has a WHERE condition)
UPDATE Items
SET StartPrice =16500
WHERE ItemName = 'Samsung TV 55';

SELECT * FROM Items;

UPDATE Auctions
SET Status = 'Cancelled'
WHERE AuctionID = 6;

SELECT * FROM Auctions;

-- 1.3 DELETE (each one has a WHERE condition)
DELETE FROM Bids
WHERE AuctionID =6;


SELECT * FROM Bidders
WHERE Email = 'test.bidder@gmail.com';

DELETE FROM Bidders
WHERE   Email ='test.bidder@gmail.com';

SELECT COUNT(*) FROM Bids;
SELECT COUNT(*) FROM Bidders;

SELECT * INTO Bids_Copy FROM Bids;

SELECT COUNT(*) AS RowsBeforeTruncate FROM Bids_Copy;

-- 1.4 TRUNCATE (on a copy of Bids, so the original data is not lost)

TRUNCATE TABLE Bids_Copy ;
SELECT COUNT(*) AS RowsAfterTruncate FROM Bids_Copy;

SELECT COUNT(*) AS BidsCount FROM Bids;
SELECT COUNT(*) AS CopyCount FROM Bids_Copy;

DROP TABLE Bids_Copy;

SELECT name FROM sys.tables;


GO

-- PART 2 - SELECT & SUB-QUERIES
-- aliases + IN + AND+ BETWEEN + ORDER BY DESC 
SELECT i.ItemName      AS Item,
       i.ItemCondition AS Condition,
       i.StartPrice    AS Price
FROM Items AS i
WHERE i.ItemCondition IN ('New', 'Used')
  AND i.StartPrice BETWEEN 3000 AND 20000
ORDER BY i.StartPrice DESC;

--LIKE + OR + ORDER BY ASC
SELECT s.FullName AS Seller,
       s.Email    AS EmailAddress
FROM Sellers AS s
WHERE s.FullName LIKE 'Ahmed%'
   OR s.FullName LIKE '%Salah'
ORDER BY s.FullName ASC;

--SUB-QUERY with aggregate
SELECT i.ItemName   AS Item,
       i.StartPrice AS Price
FROM Items AS i
WHERE i.StartPrice > (SELECT AVG(StartPrice) FROM Items)
ORDER BY i.StartPrice DESC;

--SUB-QUERY with IN
SELECT b.BidderID AS ID,
       b.FullName AS Bidder
FROM Bidders AS b
WHERE b.BidderID IN (SELECT BidderID
                     FROM Bids
                     WHERE BidAmount > 20000)
ORDER BY b.FullName ASC;

-- PART 3 - JOINS
--INNER JOIN
SELECT b.BidID,
       bd.FullName AS Bidder,
       b.BidAmount,
       b.BidTime
FROM Bids AS b
INNER JOIN Bidders AS bd
        ON b.BidderID = bd.BidderID
ORDER BY b.BidID;

--LEFT JOIN 
SELECT s.SellerID,
       s.FullName AS Seller,
       i.ItemName
FROM Sellers AS s
LEFT JOIN Items AS i
       ON s.SellerID = i.SellerID
ORDER BY s.SellerID;

-- RIGHT JOIN
SELECT a.AuctionID,
       a.Status,
       i.ItemName
FROM Auctions AS a
RIGHT JOIN Items AS i
        ON a.ItemID = i.ItemID
ORDER BY i.ItemID;


--FULL OUTER JOIN 
SELECT bd.BidderID,
       bd.FullName AS Bidder,
       b.BidID,
       b.BidAmount
FROM Bidders AS bd
FULL OUTER JOIN Bids AS b
             ON bd.BidderID = b.BidderID
ORDER BY bd.BidderID;

--JOIN tables (Sellers, Items, Auctions
SELECT s.FullName AS Seller,
       i.ItemName AS Item,
       a.Status,
       a.EndTime
FROM Sellers AS s
INNER JOIN Items AS i
        ON s.SellerID = i.SellerID
INNER JOIN Auctions AS a
        ON i.ItemID = a.ItemID
ORDER BY s.FullName, i.ItemName;


-- PART 4 - AGGREGATION & GROUPING
SELECT COUNT(*)       AS TotalBids,
       SUM(BidAmount) AS TotalAmount,
       AVG(BidAmount) AS AverageBid,
       MAX(BidAmount) AS HighestBid,
       MIN(BidAmount) AS LowestBid
FROM Bids;

-- GROUP BY (number of bids and highest bid 
SELECT AuctionID,
       COUNT(*)       AS NumberOfBids,
       MAX(BidAmount) AS HighestBid
FROM Bids
GROUP BY AuctionID
ORDER BY AuctionID;

--GROUP BY + HAVING 
SELECT BidderID,
       COUNT(*) AS NumberOfBids
FROM Bids
GROUP BY BidderID
HAVING COUNT(*) >= 3
ORDER BY NumberOfBids DESC;
GO

DROP VIEW IF EXISTS vw_NewItems;
DROP VIEW IF EXISTS vw_AuctionSummary;
GO
-- PART 5 - VIEWS (create, use, drop

CREATE VIEW vw_NewItems
AS
SELECT ItemID, ItemName, StartPrice
FROM Items
WHERE ItemCondition = 'New';
GO

-- based on a JOIN + GROUP BY 
CREATE VIEW vw_AuctionSummary
AS
SELECT a.AuctionID,
       i.ItemName,
       a.Status,
       COUNT(b.BidID)   AS NumberOfBids,
       MAX(b.BidAmount) AS HighestBid
FROM Auctions AS a
INNER JOIN Items AS i
        ON a.ItemID = i.ItemID
LEFT JOIN Bids AS b
       ON a.AuctionID = b.AuctionID
GROUP BY a.AuctionID, i.ItemName, a.Status;
GO

-- Use (SELECT from) the views
SELECT * FROM vw_NewItems ORDER BY StartPrice DESC;

SELECT * FROM vw_AuctionSummary ORDER BY AuctionID;

SELECT ItemName, HighestBid
FROM vw_AuctionSummary
WHERE NumberOfBids >= 3;

-- DROP one of the views
DROP VIEW vw_NewItems;
GO

-- Check: only vw_AuctionSummary
SELECT name AS ViewName FROM sys.views;
