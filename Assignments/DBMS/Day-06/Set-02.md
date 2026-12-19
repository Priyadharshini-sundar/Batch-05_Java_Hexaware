# Set 2 – Insurance Policy Reporting 
```sql
CREATE DATABASE InsuranceDB;

USE InsuranceDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    date_of_birth DATE
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    customer_id INT,
    agent_name VARCHAR(50),
    product_name VARCHAR(50),
    policy_number VARCHAR(30),
    start_date DATE,
    expiry_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE premiums (
    premium_id INT PRIMARY KEY,
    policy_id INT,
    premium_amount DECIMAL(10,2),
    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);
```

```sql
INSERT INTO customers VALUES
(1, 'Arun', '1995-05-12'),
(2, 'Priya', '1988-08-20'),
(3, 'Kavin', '2000-03-15'),
(4, 'Divya', '1975-11-10'),
(5, 'Rahul', '1990-01-25'),
(6, 'Meena', '1965-06-18');
```

```sql
INSERT INTO policies VALUES
(1001, 1, 'Rajesh', 'Life Insurance',
 'POL12345678', '2026-01-01',
 DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'Active'),

(1002, 1, 'Suresh', 'Health Insurance',
 'POL23456789', '2026-02-01',
 DATE_ADD(CURDATE(), INTERVAL 20 DAY), 'Active'),

(1003, 2, 'Rajesh', 'Health Insurance',
 'POL34567890', '2026-03-01',
 DATE_ADD(CURDATE(), INTERVAL 60 DAY), 'Active'),

(1004, 3, 'Karthik', 'Vehicle Insurance',
 'POL45678901', '2026-04-01',
 DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'Active'),

(1005, 4, 'Suresh', 'Life Insurance',
 'POL56789012', '2025-01-01',
 '2026-01-01', 'Expired'),

(1006, 5, 'Karthik', 'Home Insurance',
 'POL67890123', '2026-05-01',
 DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'Active');
```

```sql
INSERT INTO premiums VALUES
(1, 1001, 15000),
(2, 1002, 12000),
(3, 1003, 10000),
(4, 1004, 8000),
(5, 1005, 20000),
(6, 1006, 18000);
```
```sql
INSERT INTO claims VALUES
(1, 1001, 5000, '2026-06-10'),
(2, 1002, 9000, '2026-07-15'),
(3, 1003, 3000, '2026-08-20'),
(4, 1004, 6000, '2026-09-12'),
(5, 1005, 2000, '2025-10-10');
```

```sql
SELECT
    p.policy_id,
    c.customer_name,
    p.product_name,
    p.expiry_date,
    DATEDIFF(p.expiry_date, d.today_date) AS DaysRemaining
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
CROSS JOIN (
    SELECT CURDATE() AS today_date
) d
WHERE p.expiry_date BETWEEN d.today_date
    AND DATE_ADD(d.today_date, INTERVAL 30 DAY);
```
<img width="577" height="192" alt="image" src="https://github.com/user-attachments/assets/5b1274c6-6d74-48a6-88ac-316569dbad49" />

```sql
SELECT
    p.product_name,
    COUNT(p.policy_id) AS TotalPolicies,
    SUM(pr.premium_amount) AS TotalPremium,
    AVG(pr.premium_amount) AS AveragePremium
FROM policies p
INNER JOIN premiums pr
    ON p.policy_id = pr.policy_id
GROUP BY p.product_name;
```
<img width="491" height="157" alt="image" src="https://github.com/user-attachments/assets/99e57b65-69d2-4062-802b-bbc4d90e9b90" />

```sql
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS ActivePolicies
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;
```
<img width="355" height="85" alt="image" src="https://github.com/user-attachments/assets/bb0ddb61-8a83-4b0c-8cce-e1a34f9b7468" />

Claim Ratio Formula:

```text
Claim Ratio = (Total Claim Amount / Total Premium Amount) * 100
```

```sql
SELECT
    p.product_name,
    SUM(pr.premium_amount) AS TotalPremium,
    SUM(COALESCE(cl.claim_amount, 0)) AS TotalClaims,
    ROUND(
        SUM(COALESCE(cl.claim_amount, 0))
        / SUM(pr.premium_amount) * 100,
        2
    ) AS ClaimRatio
FROM policies p
INNER JOIN premiums pr
    ON p.policy_id = pr.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
GROUP BY p.product_name;
```
<img width="472" height="177" alt="image" src="https://github.com/user-attachments/assets/3801d5c0-15c2-426b-9b3d-92f0746f76ab" />

```sql
SELECT
    p.policy_id,
    p.policy_number,
    p.product_name,
    p.status
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;
```
<img width="407" height="82" alt="image" src="https://github.com/user-attachments/assets/7dbaa7db-adf5-46af-9873-838d92f65a56" />

```sql
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) < 30
            THEN 'Below 30'

        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE())
            BETWEEN 30 AND 45
            THEN '30 - 45'

        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE())
            BETWEEN 46 AND 60
            THEN '46 - 60'

        ELSE 'Above 60'
    END AS AgeGroup,

    CONCAT(
        'Average Premium: ',
        ROUND(AVG(pr.premium_amount), 2)
    ) AS AveragePremium

FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
INNER JOIN premiums pr
    ON p.policy_id = pr.policy_id
GROUP BY AgeGroup;
```
<img width="316" height="131" alt="image" src="https://github.com/user-attachments/assets/b06c1582-4219-422c-888b-a17fcc4d49cc" />

```sql
SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS PolicyMonth,
    COUNT(policy_id) AS TotalNewPolicies
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY PolicyMonth;
```
<img width="256" height="195" alt="image" src="https://github.com/user-attachments/assets/a5994ab0-efe9-45ec-a4cb-ecf4972120ae" />

```sql
SELECT
    p.agent_name,
    COUNT(p.policy_id) AS TotalPolicies,
    SUM(pr.premium_amount) AS TotalPremium
FROM policies p
INNER JOIN premiums pr
    ON p.policy_id = pr.policy_id
GROUP BY p.agent_name
ORDER BY TotalPremium DESC
LIMIT 5;
```
<img width="317" height="127" alt="image" src="https://github.com/user-attachments/assets/c38c870a-79c5-44b0-b891-70141e7d40fa" />

```sql
SELECT
    policy_id,
    expiry_date,
    DATE_ADD(expiry_date, INTERVAL 30 DAY) AS RenewalReminderDate
FROM policies;
```
<img width="365" height="195" alt="image" src="https://github.com/user-attachments/assets/3b4251bc-656c-4d56-8068-c28efa15846a" />
```sql
SELECT
    policy_id,
    DATEDIFF(expiry_date, CURDATE()) AS DaysRemaining
FROM policies;
```
<img width="287" height="197" alt="image" src="https://github.com/user-attachments/assets/d32eed88-1e65-4385-a46c-362890ce9139" />

```sql
SELECT
    customer_name,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 30
            THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())
            BETWEEN 30 AND 45
            THEN 'Middle Age'
        ELSE 'Senior'
    END AS AgeCategory
FROM customers;
```
<img width="300" height="197" alt="image" src="https://github.com/user-attachments/assets/44507cd9-f662-4bea-8cfc-ff27a4dd6209" />

```sql
SELECT
    CONCAT(customer_name, ' - ', policy_number) AS CustomerPolicy
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id;
```
<img width="195" height="187" alt="image" src="https://github.com/user-attachments/assets/e9076ead-471b-4e73-bd38-c6ef4a0ce795" />

```sql
SELECT
    policy_id,
    CONCAT(
        'XXXXXX',
        SUBSTRING(policy_number, -4)
    ) AS MaskedPolicyNumber
FROM policies;
```
<img width="255" height="201" alt="image" src="https://github.com/user-attachments/assets/e0ee5a37-49b7-4d62-affd-404670afcd38" />

```sql
SELECT
    p.product_name,
    SUM(COALESCE(cl.claim_amount, 0)) AS TotalClaims,
    SUM(pr.premium_amount) AS TotalPremium,
    ROUND(
        SUM(COALESCE(cl.claim_amount, 0))
        / SUM(pr.premium_amount) * 100,
        2
    ) AS ClaimRatio
FROM policies p
INNER JOIN premiums pr
    ON p.policy_id = pr.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
GROUP BY p.product_name
HAVING ClaimRatio > 60;
```
<img width="447" height="87" alt="image" src="https://github.com/user-attachments/assets/57a9c3f7-7df6-4933-baa8-104083ccc344" />

```sql
SELECT
    c.customer_name,
    p.policy_id
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id;
```
<img width="242" height="201" alt="image" src="https://github.com/user-attachments/assets/7975eb52-3b86-4b6b-a1ff-10a5cc16a98b" />

```sql
SELECT
    p.policy_id,
    cl.claim_id
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id;
```
<img width="207" height="196" alt="image" src="https://github.com/user-attachments/assets/4cfb7d0b-da53-4434-a709-029b548e7812" />

```sql
SELECT
    p.policy_id,
    d.today_date
FROM policies p
CROSS JOIN (
    SELECT CURDATE() AS today_date
) d;
```
<img width="198" height="192" alt="image" src="https://github.com/user-attachments/assets/1a8d6549-ddca-4c90-8506-be3195e82a0a" />

