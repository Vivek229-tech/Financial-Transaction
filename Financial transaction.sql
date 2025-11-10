
CREATE DATABASE financial_transactions_db;
USE financial_transactions_db;
CREATE TABLE financial_transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    supplier_name VARCHAR(50),
    transaction_date DATE,
    amount DECIMAL(10, 2),
    currency VARCHAR(10)
);
INSERT INTO financial_transactions (transaction_id, customer_id, supplier_name, transaction_date, amount, currency)
VALUES
    (1, 101, 'ABC Corp', '2024-01-15', 1000.00, 'USD'),
    (2, 102, 'XYZ Ltd', '2024-01-20', 1500.50, 'EUR'),
    (3, 103, 'Global Inc', '2024-02-05', 2000.00, 'GBP'),
    (4, 104, 'ABC Corp', '2024-02-10', 500.25, 'USD');

    CREATE TABLE customer_details (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);
INSERT INTO customer_details (customer_id, customer_name, email, phone)
VALUES
    (101, 'John Doe', 'john.doe@example.com', '123-456-7890'),
    (102, 'Jane Smith', 'jane.smith@example.com', '234-567-8901'),
    (103, 'Mike Johnson', 'mike.johnson@example.com', '345-678-9012'),
    (104, 'Emily Davis', 'emily.davis@example.com', '456-789-0123');

    SELECT t.*,c.customer_name,c.email,c.phone
    FROM financial_transactions as t
    INNER JOIN customer_details as c
    ON t.customer_id =c.customer_id;

CREATE DATABASE financial_data_warehouse;
USE financial_data_warehouse;
CREATE TABLE financial_analysis (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    supplier_name VARCHAR(50),
    transaction_date DATE,
    amount DECIMAL(10, 2),
    currency VARCHAR(10)
);
    
alter table financial_analysis
add [customer_name][varchar](50) NULL,
    [customer_email][varchar](100) Null,
    [customer_phone][varchar](20) null;

TRUNCATE TABLE financial_analysis;

CREATE TABLE Exchange_rates (
    from_currency   VARCHAR(10),
    to_currency     VARCHAR(10),
    exchange_rates  DECIMAL(10,2),
    Apply_date      DATE
);


TRUNCATE TABLE Exchange_rates;

CREATE TABLE Supplier(
            supplier_id int,
            supplier_name varchar(50),
            contact_name varchar(50),
            phone varchar(20)
            );
            
DROP TABLE exchange_rates;


SELECT*FROM financial_analysis;

SELECT*FROM Exchange_rates;
            
