CREATE DATABASE credit_card_analytics;
USE credit_card_analytics;
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    age INT,
    annual_income DECIMAL(12,2),
    customer_segment VARCHAR(50),
    city VARCHAR(100),
    employment_type VARCHAR(50)
);
CREATE TABLE cards (
    card_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    card_type VARCHAR(30),
    credit_limit DECIMAL(12,2),
    activation_status VARCHAR(30),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
CREATE TABLE transactions (
    transaction_id VARCHAR(50) PRIMARY KEY,
    card_id VARCHAR(50),
    transaction_date DATE,
    amount DECIMAL(12,2),
    merchant_category VARCHAR(50),
    payment_type VARCHAR(50),
    merchant_city VARCHAR(100),
    year INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    transaction_month VARCHAR(10),

    FOREIGN KEY (card_id)
        REFERENCES cards(card_id)
);
SHOW TABLES;
DESCRIBE customers;
DESCRIBE cards;
DESCRIBE transactions;
USE credit_card_analytics;

SELECT COUNT(*) AS transaction_rows
FROM transactions;
SELECT *
FROM transactions
LIMIT 5;
SELECT COUNT(DISTINCT transaction_id) AS unique_transactions
FROM transactions;

SELECT *
FROM transactions
WHERE transaction_id = 'T1042989';
SELECT *
FROM transactions
WHERE transaction_id IS NULL;
SELECT 
    COUNT(*) AS total_rows,
    COUNT(transaction_id) AS non_null_transaction_ids,
    COUNT(DISTINCT transaction_id) AS unique_transaction_ids
FROM transactions;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT COUNT(*) AS total_cards
FROM cards;
SELECT 
    customer_id,
    COUNT(*) AS record_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT 
    card_id,
    COUNT(*) AS record_count
FROM cards
GROUP BY card_id
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS invalid_cards
FROM cards c
LEFT JOIN customers cu
    ON c.customer_id = cu.customer_id
WHERE cu.customer_id IS NULL;
SELECT COUNT(*) AS invalid_transactions
FROM transactions t
LEFT JOIN cards c
    ON t.card_id = c.card_id
WHERE c.card_id IS NULL;

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value,
    ROUND(MIN(amount), 2) AS minimum_transaction,
    ROUND(MAX(amount), 2) AS maximum_transaction
FROM transactions;
SELECT
    cu.customer_segment,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN cards c
    ON t.card_id = c.card_id
JOIN customers cu
    ON c.customer_id = cu.customer_id
GROUP BY cu.customer_segment
ORDER BY total_transaction_value DESC;

SELECT
    cu.customer_segment,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(
        100 * SUM(t.amount) /
        (SELECT SUM(amount) FROM transactions),
        2
    ) AS transaction_value_share_pct,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN cards c
    ON t.card_id = c.card_id
JOIN customers cu
    ON c.customer_id = cu.customer_id
GROUP BY cu.customer_segment
ORDER BY transaction_value_share_pct DESC;

SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(annual_income), 2) AS average_annual_income,
    ROUND(MIN(annual_income), 2) AS minimum_income,
    ROUND(MAX(annual_income), 2) AS maximum_income
FROM customers
GROUP BY customer_segment
ORDER BY average_annual_income DESC;

SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM customers),
        2
    ) AS customer_share_pct
FROM customers
GROUP BY customer_segment
ORDER BY customer_count DESC;

SELECT
    cu.customer_segment,
    COUNT(DISTINCT cu.customer_id) AS customers,
    COUNT(t.transaction_id) AS transactions,
    ROUND(
        COUNT(t.transaction_id) /
        COUNT(DISTINCT cu.customer_id),
        2
    ) AS transactions_per_customer,
    ROUND(
        SUM(t.amount) /
        COUNT(DISTINCT cu.customer_id),
        2
    ) AS transaction_value_per_customer
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY cu.customer_segment
ORDER BY transaction_value_per_customer DESC;

SELECT
    cu.customer_segment,
    COUNT(DISTINCT c.card_id) AS card_count,
    ROUND(AVG(c.credit_limit), 2) AS average_credit_limit,
    ROUND(MIN(c.credit_limit), 2) AS minimum_credit_limit,
    ROUND(MAX(c.credit_limit), 2) AS maximum_credit_limit
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
GROUP BY cu.customer_segment
ORDER BY average_credit_limit DESC;

SELECT
    cu.customer_segment,
    COUNT(DISTINCT cu.customer_id) AS customer_count,
    COUNT(DISTINCT c.card_id) AS card_count,
    ROUND(
        COUNT(DISTINCT c.card_id) * 1.0 /
        COUNT(DISTINCT cu.customer_id),
        2
    ) AS cards_per_customer
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
GROUP BY cu.customer_segment
ORDER BY cards_per_customer DESC;

SELECT
    c.card_type,
    COUNT(DISTINCT c.card_id) AS card_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM cards c
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY c.card_type
ORDER BY total_transaction_value DESC;

SELECT
    cu.customer_segment,
    c.card_type,
    COUNT(DISTINCT c.card_id) AS card_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY
    cu.customer_segment,
    c.card_type
ORDER BY
    cu.customer_segment,
    total_transaction_value DESC;

SELECT
    cu.customer_segment,
    c.card_type,
    COUNT(DISTINCT c.card_id) AS card_count
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
GROUP BY
    cu.customer_segment,
    c.card_type
ORDER BY
    cu.customer_segment,
    card_count DESC;
    
SELECT
    cu.customer_segment,
    c.card_type,
    COUNT(DISTINCT c.card_id) AS card_count,
    ROUND(
        100.0 * COUNT(DISTINCT c.card_id) /
        SUM(COUNT(DISTINCT c.card_id)) OVER (
            PARTITION BY cu.customer_segment
        ),
        2
    ) AS card_share_pct
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
GROUP BY
    cu.customer_segment,
    c.card_type
ORDER BY
    cu.customer_segment,
    card_share_pct DESC;  
    
SELECT
    merchant_category,
    COUNT(transaction_id) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY merchant_category
ORDER BY total_transaction_value DESC; 

SELECT
    cu.customer_segment,
    t.merchant_category,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN cards c
    ON t.card_id = c.card_id
JOIN customers cu
    ON c.customer_id = cu.customer_id
GROUP BY
    cu.customer_segment,
    t.merchant_category
ORDER BY
    cu.customer_segment,
    total_transaction_value DESC;   
    
SELECT
    payment_type,
    COUNT(transaction_id) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY payment_type
ORDER BY total_transaction_value DESC;

SELECT
    cu.customer_segment,
    t.payment_type,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN cards c
    ON t.card_id = c.card_id
JOIN customers cu
    ON c.customer_id = cu.customer_id
GROUP BY
    cu.customer_segment,
    t.payment_type
ORDER BY
    cu.customer_segment,
    transaction_count DESC;
    
SELECT
    transaction_month,
    COUNT(transaction_id) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY transaction_month
ORDER BY transaction_month;

WITH monthly_data AS (
    SELECT
        transaction_month,
        COUNT(transaction_id) AS transaction_count,
        SUM(amount) AS total_transaction_value,
        AVG(amount) AS average_transaction_value
    FROM transactions
    GROUP BY transaction_month
)

SELECT
    transaction_month,
    transaction_count,
    ROUND(total_transaction_value, 2) AS total_transaction_value,
    ROUND(average_transaction_value, 2) AS average_transaction_value,
    ROUND(
        100 * (
            total_transaction_value
            - LAG(total_transaction_value)
              OVER (ORDER BY transaction_month)
        )
        /
        LAG(total_transaction_value)
        OVER (ORDER BY transaction_month),
        2
    ) AS mom_growth_pct
FROM monthly_data
ORDER BY transaction_month;

SELECT
    cu.customer_segment,
    t.transaction_month,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM transactions t
JOIN cards c
    ON t.card_id = c.card_id
JOIN customers cu
    ON c.customer_id = cu.customer_id
GROUP BY
    cu.customer_segment,
    t.transaction_month
ORDER BY
    cu.customer_segment,
    t.transaction_month;
    
SELECT
    merchant_city,
    COUNT(transaction_id) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions
GROUP BY merchant_city
ORDER BY total_transaction_value DESC;

SELECT
    cu.city,
    COUNT(DISTINCT cu.customer_id) AS customer_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY cu.city
ORDER BY total_transaction_value DESC;

SELECT
    cu.city,
    COUNT(DISTINCT cu.customer_id) AS customer_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(
        COUNT(t.transaction_id) /
        COUNT(DISTINCT cu.customer_id),
        2
    ) AS transactions_per_customer,
    ROUND(
        SUM(t.amount) /
        COUNT(DISTINCT cu.customer_id),
        2
    ) AS transaction_value_per_customer
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY cu.city
ORDER BY transaction_value_per_customer DESC;

SELECT
    c.card_id,
    c.card_type,
    c.credit_limit,
    c.activation_status,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value,
    ROUND(
        100 * SUM(t.amount) / c.credit_limit,
        2
    ) AS transaction_to_limit_pct
FROM cards c
LEFT JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY
    c.card_id,
    c.card_type,
    c.credit_limit,
    c.activation_status
ORDER BY transaction_to_limit_pct DESC;

SELECT
    c.card_id,
    c.card_type,
    c.credit_limit,
    c.activation_status,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value,
    ROUND(
        100 * SUM(t.amount) / c.credit_limit,
        2
    ) AS transaction_to_limit_pct
FROM cards c
LEFT JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY
    c.card_id,
    c.card_type,
    c.credit_limit,
    c.activation_status
ORDER BY transaction_to_limit_pct DESC
LIMIT 20;

SELECT
    c.card_type,
    COUNT(DISTINCT c.card_id) AS card_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value,
    ROUND(AVG(c.credit_limit), 2) AS average_credit_limit
FROM cards c
LEFT JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY c.card_type
ORDER BY total_transaction_value DESC;

SELECT
    c.activation_status,
    COUNT(DISTINCT c.card_id) AS card_count,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value
FROM cards c
LEFT JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY c.activation_status;

SELECT
    cu.customer_id,
    cu.customer_segment,
    cu.city,
    COUNT(t.transaction_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction_value
FROM customers cu
JOIN cards c
    ON cu.customer_id = c.customer_id
JOIN transactions t
    ON c.card_id = t.card_id
GROUP BY
    cu.customer_id,
    cu.customer_segment,
    cu.city
ORDER BY total_transaction_value DESC
LIMIT 10;    