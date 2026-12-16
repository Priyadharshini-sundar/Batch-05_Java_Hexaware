CREATE DATABASE FoodOrderingDB;
USE FoodOrderingDB;

CREATE TABLE Customer(
	CustomerID VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(50),
	Phone VARCHAR(15)
);

CREATE TABLE Food(
	FoodID VARCHAR(10) PRIMARY KEY,
    FoodName VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE DeliveryPerson(
	DeliveryPersonID VARCHAR(10) PRIMARY KEY,
    DeliveryPersonName VARCHAR(50)
);

CREATE TABLE Orders(
	OrderID VARCHAR(10) PRIMARY KEY,
    CustomerID VARCHAR(10),
    DeliveryPersonID VARCHAR(10),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (DeliveryPersonID) REFERENCES DeliveryPerson(DeliveryPersonID)
);

CREATE TABLE OrderItems(
	OrderID VARCHAR(10),
    FoodID VARCHAR(10),
    Quantity INT,
    PRIMARY KEY (OrderID, FoodID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (FoodID) REFERENCES Food(FoodID)
);


INSERT INTO Customer VALUES ('C01', 'Arun', '9876543210'),
							('C02', 'Priya', '9876543211');

INSERT INTO Food 
VALUES ('F01', 'Burger', 150),
		('F02', 'Pizza', 250),
		('F03', 'Pasta', 180);


INSERT INTO DeliveryPerson 
VALUES ('D01', 'Ravi'),
		('D02', 'Kumar');

INSERT INTO Orders 
VALUES ('O101', 'C01', 'D01'),
		('O102', 'C02', 'D02'),
        ('O103', 'C01', 'D01');

INSERT INTO OrderItems 
VALUES ('O101', 'F01', 2),
		('O101', 'F02', 1),
		('O102', 'F02', 1),
		('O102', 'F03', 2),
		('O103', 'F03', 1);

SHOW TABLES;
SELECT * FROM customer;
SELECT * FROM food;
SELECT * FROM deliveryperson;
SELECT * FROM orders;
SELECT * FROM orderitems;