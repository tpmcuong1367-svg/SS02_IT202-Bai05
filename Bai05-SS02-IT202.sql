CREATE DATABASE bai05_ss02;
USE bai05_ss02;


CREATE TABLE Wallets (
    wallet_id INT AUTO_INCREMENT,
    PRIMARY KEY (wallet_id),
    user_id INT NOT NULL,
    CONSTRAINT UC_UserWallet UNIQUE (user_id),
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT CHK_Balance_No_Debt CHECK (balance >= 0)
);


CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    wallet_id INT NOT NULL,
    CONSTRAINT fk_transaction_wallet 
    FOREIGN KEY (wallet_id) REFERENCES Wallets(wallet_id),
    transaction_type VARCHAR(20) NOT NULL,
    CONSTRAINT CHK_Transaction_Type 
    CHECK (transaction_type IN ('Deposit', 'Withdraw', 'Payment')),
    amount DECIMAL(15, 2) NOT NULL,
    CONSTRAINT CHK_Positive_Amount CHECK (amount > 0),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    CONSTRAINT CHK_Transaction_Status 
    CHECK (status IN ('Pending', 'Success', 'Failed'))
);