
# Gym Membership Database 

## Step 1 – Create Member Table
```sql
CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    plan VARCHAR(20) DEFAULT 'Basic',
    age INT CHECK (age >= 16)
);
```
### Screenshot
<img width="600" height="130" alt="image" src="https://github.com/user-attachments/assets/bff2ac3c-f36e-4996-8154-babc52377a8b" />

## Step 2 – Create Visit Table
```sql
CREATE TABLE Visit (
    member_id INT,
    visit_date DATE,
    PRIMARY KEY (member_id, visit_date),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);
```
### Screenshot
<img width="600" height="230" alt="image" src="https://github.com/user-attachments/assets/17d301c0-9604-44d4-a3b1-5cf50199dcb8" />

## Step 3 – Add Phone Column
```sql
ALTER TABLE Member
ADD COLUMN phone VARCHAR(15);
```
### Screenshot
<img width="588" height="130" alt="image" src="https://github.com/user-attachments/assets/d68a3fd1-3de5-4710-83bb-fe373ea4d8e7" />

## Step 4 – Insert Member Records
```sql
INSERT INTO Member (name, email, age, phone)
VALUES
('Asha', 'asha@mail.com', 25, '9000000001'),
('Bala', 'bala@mail.com', 30, '9000000002'),
('Chitra', 'chitra@mail.com', 22, '9000000003');
```
### Screenshot
<img width="591" height="130" alt="image" src="https://github.com/user-attachments/assets/35e0fc1c-3642-4217-b588-a18a75485437" />

## Step 5 – Insert Visit Records

**Objective:** Insert gym visit records for the members.

### SQL Code
```sql
INSERT INTO Visit (member_id, visit_date)
VALUES
(1, '2026-02-01'),
(1, '2026-02-02'),
(2, '2026-02-01'),
(3, '2026-02-03');
```
### Screenshot
<img width="237" height="130" alt="image" src="https://github.com/user-attachments/assets/2fdc0d7d-94ce-4d13-a190-4e501c6aa30c" />

## Step 6 – Update Membership Plan
```sql
UPDATE Member
SET plan = 'Premium'
WHERE member_id = 2;
```
### Screenshot
<img width="517" height="130" alt="image" src="https://github.com/user-attachments/assets/b3f1c5cb-5225-4ae9-a7f5-044eb9eb41f2" />

## Step 7 – Delete Chitra's Visit

**Objective:** Delete the visit record belonging to Chitra.

### SQL Code
```sql
DELETE FROM Visit
WHERE member_id = 3;
```
### Screenshot
<img width="233" height="180" alt="image" src="https://github.com/user-attachments/assets/fc256380-e0ca-4f14-ac13-0d50b2e0bb02" />

## Step 8 – Display Member Table
```sql
SELECT * FROM Member;
```
### Screenshot
<img width="632" height="165" alt="image" src="https://github.com/user-attachments/assets/2364992b-5411-4089-bc1d-990a7f57f0d6" />

## Step 9 – Display Visit Table

**Objective:** Display all remaining visit records.

### SQL Code
```sql
SELECT * FROM Visit;
```
### Screenshot
<img width="230" height="153" alt="image" src="https://github.com/user-attachments/assets/e08695a8-bc3a-4444-b667-f8dbf302d390" />

