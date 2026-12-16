
USE master;
GO

CREATE DATABASE OnlineAuctionDB

ON PRIMARY
(
    NAME = OnlineAuction_Primary,
    FILENAME = 'C:\SQLData\OnlineAuction_Primary.mdf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
),

(
    NAME = OnlineAuction_Secondary,
    FILENAME = 'C:\SQLData\OnlineAuction_Secondary.ndf',
    SIZE = 20MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
)

LOG ON
(
    NAME = OnlineAuction_Log1,
    FILENAME = 'C:\SQLData\OnlineAuction_Log1.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
),

(
    NAME = OnlineAuction_Log2,
    FILENAME = 'C:\SQLData\OnlineAuction_Log2.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
);
GO
