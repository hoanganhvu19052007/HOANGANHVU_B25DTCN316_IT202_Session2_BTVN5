create database bai_5;
use bai_5;
CREATE TABLE WALLETS (
    WalletID INT PRIMARY KEY,
    CustomerID INT NOT NULL UNIQUE,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0,CHECK (Balance >= 0)
);

CREATE TABLE TRANSACTIONS (
    TransactionID INT PRIMARY KEY,
    WalletID INT NOT NULL,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount > 0),
    CreatedAt DATE DEFAULT(CURRENT_DATE),
    FOREIGN KEY (WalletID) REFERENCES WALLETS(WalletID)
);
select * from WALLETS;