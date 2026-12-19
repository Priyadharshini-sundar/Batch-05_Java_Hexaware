# Set 3 – Telecom Usage and Billing

```sql
CREATE DATABASE TelecomDB;
USE TelecomDB;
```

### Plans

```sql
CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    data_limit_gb DECIMAL(5,2),
    monthly_fee DECIMAL(10,2)
);
```

### Subscribers

```sql
CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(50),
    phone_number VARCHAR(15),
    circle VARCHAR(50),
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);
```

### Call Records

```sql
CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT,
    call_date DATE,
    call_minutes INT,
    data_used_mb DECIMAL(10,2),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);
```

### Invoices

```sql
CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    invoice_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);
```

### Plans

```sql
INSERT INTO plans VALUES
(1, 'Basic Plan', 5.00, 199.00),
(2, 'Standard Plan', 10.00, 399.00),
(3, 'Premium Plan', 20.00, 699.00);
```

### Subscribers

```sql
INSERT INTO subscribers VALUES
(101, 'Arun', '9876543210', 'Chennai', 1),
(102, 'Priya', '9876543211', 'Salem', 1),
(103, 'Kavin', '9876543212', 'Chennai', 2),
(104, 'Divya', '9876543213', 'Coimbatore', 2),
(105, 'Rahul', '9876543214', 'Salem', 2),
(106, 'Meena', '9876543215', 'Coimbatore', 3);
```

### Call Records

```sql
INSERT INTO call_records VALUES
(1, 101, '2026-12-01', 120, 1500),
(2, 101, '2026-12-05', 90, 1800),
(3, 102, '2026-12-02', 60, 3000),
(4, 102, '2026-12-08', 45, 3200),
(5, 103, '2026-12-03', 200, 4000),
(6, 103, '2026-12-10', 150, 2500),
(7, 104, '2026-12-04', 100, 5000),
(8, 104, '2026-12-11', 80, 6000),
(9, 105, '2026-12-06', 75, 4500),
(10, 105, '2026-12-12', 50, 3000);
```

### Invoices

```sql
INSERT INTO invoices VALUES
(1001, 101, '2026-10-01', DATE_SUB(CURDATE(), INTERVAL 25 DAY), 199.00, 'Unpaid'),
(1002, 102, '2026-10-01', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 199.00, 'Unpaid'),
(1003, 103, '2026-11-01', DATE_SUB(CURDATE(), INTERVAL 5 DAY), 399.00, 'Paid'),
(1004, 104, '2026-11-01', DATE_SUB(CURDATE(), INTERVAL 18 DAY), 399.00, 'Unpaid'),
(1005, 105, '2026-12-01', DATE_ADD(CURDATE(), INTERVAL 5 DAY), 399.00, 'Unpaid'),
(1006, 106, '2026-12-01', DATE_ADD(CURDATE(), INTERVAL 10 DAY), 699.00, 'Unpaid'),
(1007, 101, '2026-11-01', DATE_SUB(CURDATE(), INTERVAL 2 DAY), 199.00, 'Paid'),
(1008, 103, '2026-12-01', DATE_ADD(CURDATE(), INTERVAL 15 DAY), 399.00, 'Unpaid');
```

## Total Call Minutes per Plan

```sql
SELECT
    p.plan_name,
    SUM(cr.call_minutes) AS TotalCallMinutes
FROM plans p
INNER JOIN subscribers s
    ON p.plan_id = s.plan_id
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_name;
```
<img width="265" height="105" alt="image" src="https://github.com/user-attachments/assets/95f7cb34-cb9a-4c2f-a734-6505eec292c9" />

## Subscribers Exceeding Their Data Limit

```sql
SELECT
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb,
    ROUND(SUM(cr.data_used_mb) / 1024, 2) AS DataUsedGB
FROM subscribers s
INNER JOIN plans p
    ON s.plan_id = p.plan_id
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name,
         p.plan_name, p.data_limit_gb
HAVING SUM(cr.data_used_mb) > p.data_limit_gb * 1024;
```
<img width="480" height="117" alt="image" src="https://github.com/user-attachments/assets/1b380829-375c-46ac-82bc-5d0a6535086f" />

## Month-Wise Revenue

```sql
SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS RevenueMonth,
    SUM(invoice_amount) AS TotalRevenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY RevenueMonth;
```
<img width="276" height="90" alt="image" src="https://github.com/user-attachments/assets/ad9ee06e-c743-4033-956e-8add98500ec3" />

## Invoices Overdue by More Than 15 Days

```sql
SELECT
    invoice_id,
    s.subscriber_name,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS OverdueDays,
    i.invoice_amount
FROM invoices i
INNER JOIN subscribers s
    ON i.subscriber_id = s.subscriber_id
WHERE i.payment_status = 'Unpaid'
AND DATEDIFF(CURDATE(), i.due_date) > 15;
```
<img width="552" height="117" alt="image" src="https://github.com/user-attachments/assets/4978fb32-f0e8-4a4e-a617-53364f566a92" />

## Subscribers with No Usage

```sql
SELECT
    s.subscriber_id,
    s.subscriber_name
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.call_id IS NULL;
```
<img width="262" height="110" alt="image" src="https://github.com/user-attachments/assets/2c56d8b3-c1dc-4703-83b7-f27670df56ef" />

## Average Revenue per User (ARPU) by Circle

```sql
SELECT
    s.circle,
    ROUND(
        SUM(i.invoice_amount) / COUNT(DISTINCT s.subscriber_id),
        2
    ) AS ARPU
FROM subscribers s
INNER JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
WHERE i.payment_status = 'Paid'
GROUP BY s.circle;
```
<img width="195" height="95" alt="image" src="https://github.com/user-attachments/assets/051d332b-c4f7-484a-a27f-8ea7555b0e17" />

## Plan Popularity

```sql
SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS TotalSubscribers
FROM plans p
INNER JOIN subscribers s
    ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY TotalSubscribers DESC;
```
<img width="268" height="137" alt="image" src="https://github.com/user-attachments/assets/aa2e9c5f-32cd-4451-a85f-a60930dbbfc8" />

## Top 10 Data Consumers

```sql
SELECT
    s.subscriber_id,
    s.subscriber_name,
    ROUND(SUM(cr.data_used_mb) / 1024, 2) AS TotalDataUsedGB
FROM subscribers s
INNER JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY TotalDataUsedGB DESC
LIMIT 10;
```
<img width="387" height="167" alt="image" src="https://github.com/user-attachments/assets/f3faaeb9-f396-48bc-aca4-481d55567c40" />

## Format Invoice Numbers

```sql
SELECT
    invoice_id,
    CONCAT(
        'INV-',
        YEAR(invoice_date),
        '-',
        LPAD(invoice_id, 5, '0')
    ) AS InvoiceNumber
FROM invoices;
```
<img width="257" height="247" alt="image" src="https://github.com/user-attachments/assets/fc242f18-cdc8-4c97-8e75-1ad6dc22acd8" />

## Calculate Due-Date Status

```sql
SELECT
    invoice_id,
    due_date,
    CASE
        WHEN payment_status = 'Paid' THEN 'Paid'
        WHEN DATEDIFF(due_date, CURDATE()) < 0 THEN 'Overdue'
        WHEN DATEDIFF(due_date, CURDATE()) = 0 THEN 'Due Today'
        ELSE 'Upcoming'
    END AS DueStatus
FROM invoices;
```
<img width="291" height="230" alt="image" src="https://github.com/user-attachments/assets/ed5be600-c57e-4fa5-aab8-17bb74701890" />


## Demonstrate NULL Effect on SUM() and AVG()

```sql
SELECT
    SUM(cr.data_used_mb) AS TotalUsage,
    AVG(cr.data_used_mb) AS AverageUsage,
    COUNT(cr.data_used_mb) AS UsageCount,
    COUNT(*) AS TotalRows
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id;
```
<img width="421" height="105" alt="image" src="https://github.com/user-attachments/assets/417f9390-42ff-4781-bdfe-343a92478d89" />

## Handle NULL Using IFNULL()

```sql
SELECT
    s.subscriber_name,
    SUM(IFNULL(cr.data_used_mb, 0)) AS TotalUsage
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;
```
<img width="250" height="191" alt="image" src="https://github.com/user-attachments/assets/7a4f675f-3480-43e3-a171-13320672100e" />

## Handle NULL Using COALESCE()

```sql
SELECT
    s.subscriber_name,
    COALESCE(SUM(cr.data_used_mb), 0) AS TotalUsage
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;
```
<img width="242" height="185" alt="image" src="https://github.com/user-attachments/assets/ab50066f-33fe-4382-a972-60a47a0067c9" />

## Revenue per Plan and Circle

```sql
SELECT
    p.plan_name,
    s.circle,
    SUM(i.invoice_amount) AS TotalRevenue
FROM plans p
INNER JOIN subscribers s
    ON p.plan_id = s.plan_id
INNER JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
WHERE i.payment_status = 'Paid'
GROUP BY p.plan_name, s.circle;
```
<img width="317" height="107" alt="image" src="https://github.com/user-attachments/assets/3b09d94c-91e5-46d0-b24e-5b116171b349" />

## CROSS JOIN 

```sql
SELECT
    s.subscriber_name,
    p.plan_name
FROM subscribers s
CROSS JOIN plans p;
```
<img width="262" height="335" alt="image" src="https://github.com/user-attachments/assets/3af27002-4bf4-4a35-835f-781ff6781bac" />
