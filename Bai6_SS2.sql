CREATE TABLE wallets (
    wallet_id INT PRIMARY KEY,
    customer_id INT UNIQUE, 
    balance DECIMAL(10,2) NOT NULL DEFAULT 0,
    
    CHECK (balance >= 0)
);
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    wallet_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    
    FOREIGN KEY (wallet_id) REFERENCES wallets(wallet_id),
    CHECK (amount > 0)
);