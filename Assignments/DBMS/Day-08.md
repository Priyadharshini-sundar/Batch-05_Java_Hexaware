# **Day 08 – CTEs, Window Functions and Transactions**

## **Set 1 – Bank Funds Transfer**
```sql
CREATE TABLE BankAccount (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    balance DECIMAL(10,2),
    account_status VARCHAR(20)
);

CREATE TABLE BankTransaction (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES BankAccount(account_id)
);

CREATE TABLE TransferFee (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    from_account INT,
    fee_amount DECIMAL(10,2)
);

INSERT INTO BankAccount VALUES
(101, 'Arun', 10000, 'ACTIVE'),
(102, 'Priya', 5000, 'ACTIVE'),
(103, 'Kumar', 2000, 'BLOCKED');

INSERT INTO BankTransaction
(account_id, transaction_type, amount, transaction_date)
VALUES
(101, 'DEBIT', 1000, '2026-12-01'),
(101, 'CREDIT', 2000, '2026-12-05'),
(101, 'DEBIT', 500, '2026-12-10'),
(102, 'CREDIT', 1500, '2026-12-02'),
(102, 'DEBIT', 300, '2026-12-12');
```
### **1. Funds Transfer**
```sql
START TRANSACTION;

UPDATE BankAccount
SET balance = balance - 2000
WHERE account_id = 101;

UPDATE BankAccount
SET balance = balance + 2000
WHERE account_id = 102;

COMMIT;
```

### **2. ROLLBACK**

```sql
START TRANSACTION;

UPDATE BankAccount
SET balance = balance - 1000
WHERE account_id = 101;

ROLLBACK;
```

### **3. SAVEPOINT**

```sql
START TRANSACTION;

UPDATE BankAccount
SET balance = balance - 1000
WHERE account_id = 101;

SAVEPOINT transfer_done;

INSERT INTO TransferFee(from_account, fee_amount)
VALUES (101, 50);

ROLLBACK TO SAVEPOINT transfer_done;

COMMIT;
```

### **4. CTE, ROW_NUMBER and LAG**

```sql
WITH TransactionDetails AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date
        ) AS row_num
    FROM BankTransaction
)
SELECT *,
    LAG(amount) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date
    ) AS previous_amount
FROM TransactionDetails;
```

### **5. Autocommit and Isolation Levels**

```sql
SELECT @@autocommit;

SET autocommit = 0;

START TRANSACTION;

UPDATE BankAccount
SET balance = balance + 500
WHERE account_id = 101;

ROLLBACK;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

## **Set 2 – Airline Seat Booking**

### **1. Seat Booking with FOR UPDATE**

```sql
START TRANSACTION;

SELECT seat_status
FROM Seat
WHERE seat_id = 105
FOR UPDATE;

UPDATE Seat
SET seat_status = 'BOOKED'
WHERE seat_id = 105
  AND seat_status = 'AVAILABLE';

INSERT INTO FlightBooking
    (passenger_id, flight_id, seat_id, fare, booking_date)
VALUES
    (6, 1, 105, 5500, CURDATE());

COMMIT;
```

### **2. Row Locking**

```sql
START TRANSACTION;

SELECT *
FROM Seat
WHERE seat_id = 105
FOR UPDATE;

COMMIT;
```

### **3. RANK and DENSE_RANK**

```sql
SELECT
    passenger_id,
    flight_id,
    fare,
    RANK() OVER (
        PARTITION BY flight_id ORDER BY fare DESC
    ) AS fare_rank,
    DENSE_RANK() OVER (
        PARTITION BY flight_id ORDER BY fare DESC
    ) AS dense_rank
FROM FlightBooking;
```

### **4. CTE and Running Revenue**

```sql
WITH Revenue AS (
    SELECT *,
        SUM(fare) OVER (
            PARTITION BY flight_id
            ORDER BY booking_date
        ) AS running_revenue
    FROM FlightBooking
)
SELECT *
FROM Revenue;
```

### **5. Correlated Subquery**

```sql
SELECT *
FROM FlightBooking b
WHERE fare > (
    SELECT AVG(fare)
    FROM FlightBooking
    WHERE flight_id = b.flight_id
);
```

## **Set 3 – Retail Inventory Reservation**

### **1. Inventory Reservation**

```sql
START TRANSACTION;

SELECT stock
FROM Product
WHERE product_id = 1
FOR UPDATE;

UPDATE Product
SET stock = stock - 2
WHERE product_id = 1
  AND stock >= 2;

INSERT INTO RetailOrder
    (order_id, customer_name, order_date, status)
VALUES
    (107, 'Karthik', CURDATE(), 'COMPLETED');

INSERT INTO OrderLine (order_id, product_id, quantity)
VALUES (107, 1, 2);

COMMIT;
```

### **2. Rollback for Insufficient Stock**

```sql
START TRANSACTION;

UPDATE Product
SET stock = stock - 100
WHERE product_id = 1
  AND stock >= 100;

ROLLBACK;
```

### **3. Correlated Subquery**

```sql
SELECT *
FROM Product p
WHERE stock < (
    SELECT AVG(stock)
    FROM Product p2
    WHERE p2.category = p.category
);
```

### **4. CTE and ROW_NUMBER – Top 3 Products**

```sql
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(ol.quantity * p.price) AS total_sales
    FROM Product p
    JOIN OrderLine ol
        ON p.product_id = ol.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
RankedProducts AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC
        ) AS product_rank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE product_rank <= 3;
```

### **5. LEAD and LAG – Monthly Sales**

```sql
WITH MonthlySales AS (
    SELECT
        ol.product_id,
        DATE_FORMAT(r.order_date, '%Y-%m') AS sales_month,
        SUM(ol.quantity) AS total_sales
    FROM OrderLine ol
    JOIN RetailOrder r
        ON ol.order_id = r.order_id
    GROUP BY ol.product_id, sales_month
)
SELECT *,
    LAG(total_sales) OVER (
        PARTITION BY product_id ORDER BY sales_month
    ) AS previous_sales,
    LEAD(total_sales) OVER (
        PARTITION BY product_id ORDER BY sales_month
    ) AS next_sales
FROM MonthlySales;
```

