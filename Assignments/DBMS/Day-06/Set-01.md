# Day 6 – Functions, Aggregation, Grouping and Joins
## Set 1 – Retail Sales Reporting
```sql
CREATE DATABASE RetailSalesDB;
USE RetailSalesDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    payment_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
```
**1. Customers**

```sql
INSERT INTO customers VALUES
(1,'Arun','Salem'),
(2,'Priya','Chennai'),
(3,'Kavin','Salem'),
(4,'Divya','Coimbatore'),
(5,'Rahul','Chennai');
```

**2. Products**

```sql
INSERT INTO products VALUES
(101,'Laptop','Electronics',50000),
(102,'Mobile','Electronics',20000),
(103,'Headphones','Accessories',2000),
(104,'Chair','Furniture',5000),
(105,'Mouse','Accessories',800);
```

**3. Orders**

```sql
INSERT INTO orders VALUES
(1001, 1, '2026-01-05', 'Paid'),
(1002, 1, '2026-01-10', 'Paid'),
(1003, 1, '2026-02-05', 'Pending'),
(1004, 1, '2026-03-10', 'Paid'),
(1005, 2, '2026-03-15', 'Pending'),
(1006, 3, '2026-04-05', 'Paid');
```

**4. Order Items**

```sql
INSERT INTO order_items VALUES
(1,1001,101,1,50000),
(2,1002,102,2,20000),
(3,1003,103,2,2000),
(4,1004,104,1,5000),
(5,1005,101,1,50000),
(6,1006,105,3,800);
```

---

### 1. Top 5 Products by Revenue

```sql
SELECT p.product_name,
       SUM(oi.quantity * oi.unit_price) AS Revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Revenue DESC
LIMIT 5;
```

<img width="247" height="173" alt="image" src="https://github.com/user-attachments/assets/9858ce6b-98f1-42ee-b7a1-6d053a895b76" />

### 2. Month-wise Sales

```sql
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS SalesMonth,
       SUM(oi.quantity * oi.unit_price) AS TotalSales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY SalesMonth
ORDER BY SalesMonth;
```

<img width="247" height="157" alt="image" src="https://github.com/user-attachments/assets/bcf08503-bad2-47f1-9b6b-81720a42e543" />

### 3. Customers with More Than 3 Orders

```sql
SELECT c.customer_name,
       COUNT(o.order_id) AS TotalOrders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;
```

<img width="278" height="101" alt="image" src="https://github.com/user-attachments/assets/0eb66a7e-59e9-40fe-952f-37a693955787" />

### 4. Average Basket Value per City

```sql
SELECT c.city,
       ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id),2) AS AverageBasket
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city;
```

<img width="232" height="123" alt="image" src="https://github.com/user-attachments/assets/886106a4-13c5-48c7-9c6f-19175c1e3d20" />

### 5. Orders Without Payment (LEFT JOIN)

```sql
SELECT order_id
FROM orders
WHERE payment_status = 'Pending';
```

<img width="131" height="130" alt="image" src="https://github.com/user-attachments/assets/e6f6f4d2-e66a-4aa2-b2aa-d96edc2eb587" />

### 6. Customers with No Orders

```sql
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

<img width="167" height="117" alt="image" src="https://github.com/user-attachments/assets/388e26f8-aa12-44a5-9882-84bc8b01673d" />

### 7. Product Category Revenue Share

```sql
SELECT p.category,
       SUM(oi.quantity * oi.unit_price) AS Revenue,
       ROUND(
           SUM(oi.quantity * oi.unit_price) * 100 /
           (SELECT SUM(quantity * unit_price) FROM order_items),2
       ) AS RevenuePercentage
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category;
```

<img width="365" height="140" alt="image" src="https://github.com/user-attachments/assets/7cd8bace-4709-4c1c-9ed7-00eefe6a78ba" />

### 8. Day with Highest Sales

```sql
SELECT o.order_date,
       SUM(oi.quantity * oi.unit_price) AS TotalSales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY TotalSales DESC
LIMIT 1;
```

<img width="226" height="95" alt="image" src="https://github.com/user-attachments/assets/405edcd5-b84a-4750-9d80-d9fa4471a5d1" />

## String, Date and Mathematical Functions

### 1. UPPER() – Convert Customer Names to Uppercase

```sql
SELECT UPPER(customer_name) AS CustomerName
FROM customers;
```

<img width="157" height="188" alt="image" src="https://github.com/user-attachments/assets/cc120c23-acf3-46e5-b559-0f80632a5bd8" />

### 2. CONCAT() – Combine Customer Name and City

```sql
SELECT CONCAT(customer_name, ' - ', city) AS CustomerDetails
FROM customers;
```

<img width="191" height="181" alt="image" src="https://github.com/user-attachments/assets/0d45795a-f9a2-4058-a08a-e30103b09426" />

### 3. DATEDIFF() – Calculate Days Since Order

```sql
SELECT order_id,
       DATEDIFF(CURDATE(), order_date) AS Days
FROM orders;
```

<img width="177" height="217" alt="image" src="https://github.com/user-attachments/assets/bd7ac26f-51b2-4f3e-bf8f-514469f49c8d" />

### 4. DATE_FORMAT() – Change Date Format

```sql
SELECT order_id,
       DATE_FORMAT(order_date, '%d-%m-%Y') AS FormattedDate
FROM orders;
```

<img width="237" height="200" alt="image" src="https://github.com/user-attachments/assets/df5f869f-aabc-4e70-b5a5-5b4902b3ab80" />

### 5. ROUND() – Round Average Product Price

```sql
SELECT ROUND(AVG(price), 2) AS AveragePrice
FROM products;
```

<img width="157" height="92" alt="image" src="https://github.com/user-attachments/assets/6c6e30f1-98b4-4db8-981f-353f33ec758e" />

## Aggregate Functions and NULL Behaviour

```sql
SELECT
    COUNT(*) AS TotalOrders,
    COUNT(CASE WHEN payment_status = 'Paid' THEN 1 END) AS PaidOrders,
    SUM(CASE WHEN payment_status = 'Paid' THEN 1 ELSE 0 END) AS TotalPaidOrders,
    AVG(CASE WHEN payment_status = 'Paid' THEN 1 ELSE 0 END) * 100 AS PaymentPercentage
FROM orders;
```

<img width="515" height="107" alt="image" src="https://github.com/user-attachments/assets/b6c6fee8-858f-423f-abe1-bee8d8429ef2" />

## WHERE vs HAVING

### 1. WHERE – Filter Individual Records

```sql
SELECT *
FROM orders
WHERE order_date >= '2026-03-01';
```

<img width="437" height="175" alt="image" src="https://github.com/user-attachments/assets/104ec6fe-ad5c-449c-a59e-6a351e7d55c9" />

### 2. HAVING – Filter Grouped Records

```sql
SELECT customer_id,
       COUNT(*) AS TotalOrders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3;
```
<img width="245" height="92" alt="image" src="https://github.com/user-attachments/assets/58df0fd6-7885-4e46-be7d-44b641870216" />

