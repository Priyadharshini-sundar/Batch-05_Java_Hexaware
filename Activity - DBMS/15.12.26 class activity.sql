CREATE DATABASE datatype_demo;

USE datatype_demo;

SELECT
    CHAR_LENGTH('Neha') AS Chars,
    LENGTH('Neha') AS Bytes,
    CHAR_LENGTH('José') AS Chars2,
    LENGTH('José') AS Bytes2;
    
CREATE TABLE text_demo (
    name CHAR(10),
    city VARCHAR(10)
);

INSERT INTO text_demo VALUES
('Neha', 'Salem'),
('Priya', 'Chennai');

SELECT * FROM text_demo;

CREATE TABLE number_demo (
    price DECIMAL(10,2),
    rating FLOAT
);

INSERT INTO number_demo VALUES
(1500.50, 4.5),
(2500.75, 3.8);

SELECT * FROM number_demo;

CREATE TABLE user_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    profile JSON
);

INSERT INTO user_data (name, profile)
VALUES (
    'Priya',
    '{"age":21,"city":"Salem","skills":["Java","Python","MySQL"]}'
);

SELECT * FROM user_data;

SELECT profile->'$.skills' AS skills
FROM user_data;
SELECT profile->>'$.skills[0]' AS first_skill
FROM user_data;

SELECT
    JSON_EXTRACT(profile, '$.skills') AS skills
FROM user_data;

SELECT
    name,
    JSON_EXTRACT(profile, '$.city') AS city
FROM user_data;

create table orders (
id int auto_increment primary key,
price decimal(10,2),
quantity int,
subtotal decimal(10,2) generated always as (price*quantity) virtual,
tax decimal(10,2) generated always as (price*quantity*0.18) stored);
desc orders;
insert into orders(price,quantity) values(500,2);
select * from orders;

CREATE TABLE Lesson (
    LessonID INT AUTO_INCREMENT PRIMARY KEY,
    CourseID INT,
    Title VARCHAR(100),
    SequenceOrder INT,
    DurationMinutes INT
);

INSERT INTO Lesson (CourseID, Title, SequenceOrder, DurationMinutes)
VALUES
(3, 'Introduction', 1, 30),
(3, 'Database Basics', 2, 35),
(4, 'HTML Basics', 1, 40);
 
 SELECT * FROM Lesson;
 
START TRANSACTION;

INSERT INTO Lesson (CourseID, Title, SequenceOrder, DurationMinutes)
VALUES (3, 'Testing', 3, 40);

UPDATE Lesson
SET DurationMinutes = 45
WHERE CourseID = 3 AND SequenceOrder = 3;

SELECT Title, SequenceOrder, DurationMinutes
FROM Lesson
WHERE CourseID = 3
ORDER BY SequenceOrder;

DELETE FROM Lesson
WHERE CourseID = 3 AND SequenceOrder = 3;

SELECT COUNT(*) AS Lessons
FROM Lesson
WHERE CourseID = 3;

ROLLBACK;

SELECT * FROM Lesson;

CREATE DATABASE string_functions;
USE string_functions;
SELECT
UPPER('Priyadharshini') AS Uppercase,
LOWER('Priyadharshini') AS Lowercase,
LENGTH('Priyadharshini') AS Name_Length;

SELECT
LEFT('priyadharshini@gmail.com', 5) AS Left_5,
RIGHT('priyadharshini@gmail.com', 5) AS Right_5;

SELECT LOCATE('s', 'Jurassic') AS Position;

SELECT REPLACE('Meet Lora', 'Lora', 'Alexa') AS Result;