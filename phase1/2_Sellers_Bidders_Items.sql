USE OnlineAuctionDB;
GO

-- Sellers (parent)
CREATE TABLE Sellers (
    SellerID INT IDENTITY(1,1) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    Email    VARCHAR(100) NOT NULL,
    Phone    VARCHAR(15)  NOT NULL,
    JoinDate DATE NOT NULL,
    CONSTRAINT PK_Sellers PRIMARY KEY (SellerID)
);
GO

ALTER TABLE Sellers ADD CONSTRAINT UQ_Sellers_Email UNIQUE (Email);
ALTER TABLE Sellers ADD CONSTRAINT UQ_Sellers_Phone UNIQUE (Phone);
ALTER TABLE Sellers ADD CONSTRAINT DF_Sellers_JoinDate DEFAULT GETDATE() FOR JoinDate;
GO

-- Bidders (parent
CREATE TABLE Bidders (
    BidderID INT IDENTITY(1,1) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    Email    VARCHAR(100) NOT NULL,
    Phone    VARCHAR(15)  NOT NULL,
    JoinDate DATE NOT NULL,
    CONSTRAINT PK_Bidders PRIMARY KEY (BidderID)
);
GO

ALTER TABLE Bidders ADD CONSTRAINT UQ_Bidders_Email UNIQUE (Email);
ALTER TABLE Bidders ADD CONSTRAINT DF_Bidders_JoinDate DEFAULT GETDATE() FOR JoinDate;
GO

--Items (child 

CREATE TABLE Items (
    ItemID        INT IDENTITY(1,1) NOT NULL,
    SellerID      INT NOT NULL,
    ItemName      VARCHAR(100) NOT NULL,
    Description   VARCHAR(500) NULL,
    ItemCondition VARCHAR(20) NOT NULL,
    StartPrice    DECIMAL(10,2) NOT NULL,
    CONSTRAINT PK_Items PRIMARY KEY (ItemID)
);
GO

ALTER TABLE Items ADD CONSTRAINT FK_Items_Sellers
    FOREIGN KEY (SellerID) REFERENCES Sellers(SellerID);

ALTER TABLE Items ADD CONSTRAINT CK_Items_StartPrice
    CHECK (StartPrice > 0);

ALTER TABLE Items ADD CONSTRAINT CK_Items_Condition
    CHECK (ItemCondition IN ('New', 'Used', 'Refurbished'));
GO

