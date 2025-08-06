--Nwobodo Chukwuebuka's SQL Exam

--Create a new database called AxiaStores
CREATE DATABASE AxiaStores;
USE AxiaStores;
--1. Create a table called CustumersTB
CREATE TABLE CustomersTB (
		CustomerID INT PRIMARY KEY,
		FirstName VARCHAR (50),
		LastName VARCHAR (50),
		Email VARCHAR (50),
		Phone VARCHAR (50),
		City VARCHAR (50));

--inserting 10 records into the customersTb
INSERT INTO CustomersTB ( CustomerID, FirstName, LastName, Email, Phone, City) VALUES
	(1, 'Musa', 'Ahmed', 'musa.ahmed@hotmail.com',  08031230001, 'Lagos'),
	(2, 'Ray', 'Samson', 'ray.samson@yahoo.com', 08031230002, 'Ibadan'),
	(3, 'Chinedu', 'Okafor', 'chinedu.ok@yahoo.com', 08031230003, 'Enugu'),
	(4, 'Dare', 'AdewalE', 'dare.ad@hotmail.com', 08031230004, 'Abuja'),
	(5, 'Efe', 'Ojo', 'efe.oj@gmail.com', 08031230005, 'Port Harcourt'),
	(6, 'Aisha', 'Bello', 'aisha.bello@hotmail.com', 08031230006, 'Kano'),
	(7, 'Tunde', 'Salami', 'tunde.salami@yahoo.com', 08031230007, 'Ilorin'),
	(8, 'Nneka', 'Umeh', 'nneka.umeh@gmail.com', 08031230008, 'Owerri'),
	(9, 'Kelvin', 'Peters', 'kelvin.peters@hotmail.com', 08031230009, 'Asaba'),
	(10, 'Blessing', 'Mark', 'blessing.mark@gmail.com', 08031230010, 'Uyo');

--Correcting the error in Adawale Dare's name
	UPDATE CustomersTB
	SET LastName = 'Adewale'
	WHERE FirstName = 'Dare';

-- 2. create another table called productTB
CREATE TABLE ProductTB (
		ProductID INT PRIMARY KEY,
		ProductName VARCHAR (50),
		Category VARCHAR (50),
		UnitPrice DECIMAL(10,2),
		StockQty INT);
--Insert 10 records into productTB
INSERT INTO ProductTB (ProductID, ProductName, Category, UnitPrice, StockQty) VALUES
	(1, 'Wireless Mouse', 'Accessories',  7.500, 120),
	(2, 'USB‑C Charger 65W', 'Electronics', 14.500, 75),
	(3, 'Noise‑Cancel Headset', 'Audio', 85.500, 50),
	(4, '27" 4K Monitor', 'Displays', 185.000, 20),
	(5, 'Laptop Stand', 'Accessories', 19.500, 90),
	(6, 'Bluetooth Speaker', 'Audio', 52.000, 60),
	(7, 'Mechanical Keyboard', 'Accessories', 18.500, 40),
	(8, 'WebCam 1080p', 'Electronics', 25.000, 55),
	(9, 'Smartwatch Series 5', 'Wearables', 320.000, 30),
	(10, 'Portable SSD 1TB', 'Storage', 125.000, 35);

-- 3. create a table called OrdersTB 
CREATE  TABLE OrderTB(
	OrderID INT PRIMARY KEY,
	CustomerID INT,
	ProductID INT,
	OrderDate DATE,
	Quantity INT);
--Insert 10 records into OrdersTB
INSERT INTO OrderTB (OrderID, CustomerID, ProductID, OrderDate, Quantity) VALUES
	(1001, 1, 3,  '2025‑06‑01', 1),
	(1002, 2, 1, '2025‑06‑03',  2),
	(1003, 3, 5, '2025‑06‑05',  1),
	(1004, 4, 4,  '2025‑06‑10',  1),
	(1005, 5, 2, '2025‑06‑12', 3),
	(1006, 6, 7, '2025‑06‑15', 1),
	(1007, 7, 6, '2025‑06‑18', 2),
	(1008, 8, 8, '2025‑06‑20', 1),
	(1009, 9, 9, '2025‑06‑22', 1),
	(1010, 10, 10, '2025‑06‑25', 2);

--4. Return the FirstName and Email of every customer who has ever purchased the product “Wireless Mouse”.
SELECT C.FirstName,
		C.Email,
		P.ProductName
FROM CustomersTB C
JOIN ProductTB P
ON C.CustomerID = P.ProductID
WHERE P.ProductName = 'Wireless Mouse';

--5. List all customers’ full names in ascending alphabetical order (LastName, then FirstName). 
SELECT CONCAT (LastName, ' ', FirstName) AS FullName
FROM CustomersTB
ORDER BY FullName ASC;

--6. Show every order together with the customer’s full name, the product name, quantity, unit price, total price (quantity × unit price), and order date
SELECT CONCAT (C.LastName, ' ', C.FirstName) AS FullName,
		P.ProductName,
		P.UnitPrice,
		p.StockQty,
		P.UnitPrice* P.StockQty AS 'total price',
		o.OrderDate
FROM CustomersTB C
JOIN ProductTB P
ON C.CustomerID = P.ProductID
JOIN OrderTB O
ON P.ProductID = O.ProductID
ORDER BY [total price] DESC;

--7. Show average sales per product category and sort in descending order
SELECT P.Category,
		AVG(O.Quantity) AS 'Average Sales'
FROM ProductTB P
JOIN OrderTB O
ON P.ProductID = O.ProductID
	GROUP BY P.Category
	ORDER BY [Average Sales] DESC;

--8. Which city generated the highest revenue for AxiaStores?
SELECT	C.City,
		p.UnitPrice,
		O.Quantity,
		P.UnitPrice* O.Quantity AS 'total Sales'
		
FROM ProductTB P
JOIN CustomersTB C
ON P.ProductID = C.CustomerID
JOIN OrderTB O
ON P.ProductID = O.ProductID
GROUP BY C.City, p.UnitPrice, O.Quantity
ORDER BY [total Sales] DESC;