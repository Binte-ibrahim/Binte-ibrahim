-- Create tables
CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Brand VARCHAR(50) NOT NULL,
    Year INTEGER,
    Price NUMERIC(10,2),
    Color VARCHAR(30),
    InventoryCount INTEGER DEFAULT 0
);

CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INTEGER REFERENCES Customers(CustomerID),
    CarID INTEGER REFERENCES Cars(CarID),
    SaleDate DATE NOT NULL,
    SalePrice NUMERIC(10,2) NOT NULL,
    SalespersonID INTEGER REFERENCES Salespersons(SalespersonID)
);

CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INTEGER REFERENCES Cars(CarID),
    ServiceDate DATE NOT NULL,
    ServiceType VARCHAR(50) NOT NULL,
    Cost NUMERIC(10,2) NOT NULL,
    TechnicianID INTEGER
);


INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('John Smith', 'New York', 'NY', '2020-01-15'),
('Alice Johnson', 'Boston', 'MA', '2021-03-22'),
('Robert Brown', 'Chicago', 'IL', '2019-11-05'),
('Emily Davis', 'Los Angeles', 'CA', '2022-02-18'),
('Michael Wilson', 'Houston', 'TX', '2020-07-30');


INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Camry', 'Toyota', 2022, 27500.00, 'Silver', 5),
('Accord', 'Honda', 2023, 29500.00, 'Black', 3),
('F-150', 'Ford', 2021, 42500.00, 'Blue', 7),
('Model 3', 'Tesla', 2023, 46990.00, 'White', 2),
('CX-5', 'Mazda', 2022, 28900.00, 'Red', 4),
('Corolla', 'Toyota', 2023, 22500.00, 'Blue', 6),
('Civic', 'Honda', 2022, 24500.00, 'Gray', 5),
('RAV4', 'Toyota', 2023, 32500.00, 'Black', 4);


INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Sarah Miller', 'New Sales', '2018-05-12'),
('David Wilson', 'Used Sales', '2020-02-28'),
('Jennifer Lee', 'New Sales', '2019-11-15'),
('James Taylor', 'Luxury Sales', '2017-08-22');


INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2022-03-10', 27000.00, 1),
(2, 3, '2022-04-15', 41500.00, 2),
(3, 5, '2022-05-20', 28500.00, 1),
(4, 4, '2022-06-05', 46990.00, 4),
(1, 2, '2022-07-12', 29000.00, 3),
(5, 6, '2022-08-18', 22000.00, 2),
(2, 8, '2022-09-22', 32000.00, 1),
(3, 7, '2022-10-30', 24000.00, 3);


INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2022-06-15', 'Oil Change', 89.99, 101),
(3, '2022-07-20', 'Tire Rotation', 59.99, 102),
(5, '2022-08-10', 'Brake Service', 299.99, 103),
(2, '2022-09-05', 'Battery Replacement', 199.99, 101),
(4, '2022-10-12', 'Software Update', 150.00, 104),
(1, '2022-11-18', 'Annual Maintenance', 350.00, 102);


-- PART 01 
SELECT COUNT(*) AS TotalCustomers FROM Customers;

SELECT AVG(SalePrice) AS AverageSalePrice FROM Sales;

SELECT MAX(SalePrice) AS MostExpensiveCarSold FROM Sales;

SELECT SUM(InventoryCount) AS TotalInventoryCount FROM Cars;

SELECT MIN(SaleDate) AS EarliestSaleDate, MAX(SaleDate) AS MostRecentSaleDate FROM Sales;


-- PART 2 

SELECT Brand, COUNT(Model) AS ModelCount 
FROM Cars 
GROUP BY Brand;

SELECT s.SalespersonID, sp.Name, SUM(s.SalePrice) AS TotalSalesAmount
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name;

SELECT c.Model, AVG(s.SalePrice) AS AverageSalePrice
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model;

SELECT ServiceType, AVG(Cost) AS AverageServiceCost
FROM ServiceRecords
GROUP BY ServiceType;

SELECT Brand, Color, COUNT(*) AS CarCount
FROM Cars
GROUP BY Brand, Color;


-- PART 3

SELECT Brand, COUNT(Model) AS ModelCount
FROM Cars
GROUP BY Brand
HAVING COUNT(Model) > 5;

SELECT c.Model, COUNT(s.SaleID) AS SaleCount
FROM Sales s
JOIN Cars c ON s.CarID = c.CarID
GROUP BY c.Model
HAVING COUNT(s.SaleID) > 10;

SELECT s.SalespersonID, sp.Name, AVG(s.SalePrice) AS AverageSalePrice
FROM Sales s
JOIN Salespersons sp ON s.SalespersonID = sp.SalespersonID
GROUP BY s.SalespersonID, sp.Name
HAVING AVG(s.SalePrice) > 50000;

SELECT DATE_PART('month', SaleDate) AS Month, COUNT(*) AS SalesCount
FROM Sales
GROUP BY DATE_PART('month', SaleDate)
HAVING COUNT(*) > 20;

SELECT ServiceType, AVG(Cost) AS AverageCost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;


SELECT * FROM Cars
SELECT * FROM Customers
SELECT * FROM Sales
SELECT * FROM ServiceRecords


