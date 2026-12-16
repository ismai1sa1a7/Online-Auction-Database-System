USE OnlineAuctionDB;
GO

--Auctions (child
 CREATE TABLE Auctions (
    AuctionID INT IDENTITY(1,1) NOT NULL,
    ItemID    INT NOT NULL,
    StartTime DATETIME NOT NULL,
    EndTime   DATETIME NOT NULL,
    Status    VARCHAR(15) NOT NULL,
    CONSTRAINT PK_Auctions PRIMARY KEY (AuctionID)
);
GO

ALTER TABLE Auctions ADD CONSTRAINT FK_Auctions_Items
    FOREIGN KEY (ItemID) REFERENCES Items(ItemID);

ALTER TABLE Auctions ADD CONSTRAINT CK_Auctions_Time
    CHECK (EndTime > StartTime);

ALTER TABLE Auctions ADD CONSTRAINT CK_Auctions_Status
    CHECK (Status IN ('Active', 'Closed', 'Cancelled'));

ALTER TABLE Auctions ADD CONSTRAINT DF_Auctions_StartTime
    DEFAULT GETDATE() FOR StartTime;

ALTER TABLE Auctions ADD CONSTRAINT DF_Auctions_Status
    DEFAULT 'Active' FOR Status;
GO

-- Bids (linking table
    
    CREATE TABLE Bids (
    BidID     INT IDENTITY(1,1) NOT NULL,
    AuctionID INT NOT NULL,
    BidderID  INT NOT NULL,
    BidAmount DECIMAL(10,2) NOT NULL,
    BidTime   DATETIME NOT NULL,
    CONSTRAINT PK_Bids PRIMARY KEY (BidID)
);
GO

ALTER TABLE Bids ADD CONSTRAINT FK_Bids_Auctions
    FOREIGN KEY (AuctionID) REFERENCES Auctions(AuctionID);

ALTER TABLE Bids ADD CONSTRAINT FK_Bids_Bidders
    FOREIGN KEY (BidderID) REFERENCES Bidders(BidderID);

ALTER TABLE Bids ADD CONSTRAINT CK_Bids_Amount
    CHECK (BidAmount > 0);

ALTER TABLE Bids ADD CONSTRAINT DF_Bids_BidTime
    DEFAULT GETDATE() FOR BidTime;
 GO

 -- Payments (child )

CREATE TABLE Payments (
    PaymentID   INT IDENTITY(1,1) NOT NULL,
    AuctionID   INT NOT NULL,
    BidderID    INT NOT NULL,
    Amount      DECIMAL(10,2) NOT NULL,
    PaymentDate DATE NOT NULL,
    Method      VARCHAR(10) NOT NULL,
    CONSTRAINT PK_Payments PRIMARY KEY (PaymentID)
);
GO

ALTER TABLE Payments ADD CONSTRAINT FK_Payments_Auctions
    FOREIGN KEY (AuctionID) REFERENCES Auctions(AuctionID);

ALTER TABLE Payments ADD CONSTRAINT FK_Payments_Bidders
    FOREIGN KEY (BidderID) REFERENCES Bidders(BidderID);

ALTER TABLE Payments ADD CONSTRAINT UQ_Payments_Auction
    UNIQUE (AuctionID);

ALTER TABLE Payments ADD CONSTRAINT CK_Payments_Amount
    CHECK (Amount > 0);

ALTER TABLE Payments ADD CONSTRAINT CK_Payments_Method
    CHECK (Method IN ('Cash', 'Card', 'Wallet'));

ALTER TABLE Payments ADD CONSTRAINT DF_Payments_Date
    DEFAULT GETDATE() FOR PaymentDate;
GO
 
