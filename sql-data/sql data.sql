create database ecommerce;
use ecommerce;
CREATE TABLE Customers (
  CustomerID VARCHAR(10) PRIMARY KEY,
  CustomerName VARCHAR(50),
  Age VARCHAR(20),
  Gender VARCHAR(10),
  City VARCHAR(50),
  Region VARCHAR(20)
);
desc customers;

CREATE TABLE Products (
  ProductID VARCHAR(10) PRIMARY KEY,
  ProductName VARCHAR(50),
  Category VARCHAR(30),
  Cost VARCHAR(20),
  Supplier VARCHAR(50)
);

CREATE TABLE Orders (
  OrderID VARCHAR(10) PRIMARY KEY,
  CustomerID VARCHAR(10),
  ProductID VARCHAR(10),
  OrderDate VARCHAR(20),
  Quantity VARCHAR(20),
  Price VARCHAR(20),
  Discount VARCHAR(20),
  Region VARCHAR(20),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES
('C001', 'Ramesh Kumar', '28', 'male', 'Delhi', 'North'),
('C002', 'Priya Singh', '34', 'FEMALE', 'banglore', 'South'),
('C003', 'Arjun Patel', 'twenty six', 'M', 'Mumbai', 'west'),
('C004', 'Sneha Reddy', '30', 'F', 'kolkatta', 'East'),
('C005', 'Vijay Sharma', NULL, 'Male', 'delhi', 'north'),
('C006', 'Kavya Nair', '29', 'female', 'chennai', 'south'),
('C007', 'Aditya Mehta', '31', 'Male', 'Bhubaneshwar', 'EAST'),
('C008', 'Meena Das', '27', 'F', 'Pune', 'west'),
('C009', 'Rahul Verma', '33', 'male', 'Jaipur', 'nort'),
('C010', 'Aishwarya Rao', '24', 'F', 'hyd', 'south'),
('C011', 'Karan Singh', '32', 'male', 'HYD', 'SOUTH'),
('C012', 'Neha Gupta', '29', 'Female', 'Hyd', 'South'),
('C013', 'Arvind Iyer', '26', 'Male', 'chennai', 'EAST'),
('C014', 'Divya Jain', NULL, 'F', 'Kochi', 'soth'),
('C015', 'Rajesh Khanna', '27', 'Male', 'Chandigarh', 'North'),
('C016', 'Isha Bansal', '25', 'Female', 'surat', 'West'),
('C017', 'Manish Pandey', 'thirty', 'male', 'patna', 'east'),
('C018', 'Reena Joseph', '28', 'Female', 'trivandrum', 'South'),
('C019', 'Mohit Goyal', '29', 'male', 'delhi', 'NORTH'),
('C020', 'Tanya Kapoor', NULL, 'Female', 'ahmedabad', 'WEST');

INSERT INTO Products VALUES
('P001', 'Laptop', 'electronic', '800', 'Techmart'),
('P002', 'T-Shirt', 'Fashion', 'two hundred', 'TrendWear'),
('P003', 'Headphones', 'Electronic', '500', 'soundmax'),
('P004', 'Coffee maker', 'Home Appliance', '400', 'BrewHouse'),
('P005', 'Backpack', 'fashon', '150', 'CarryPro'),
('P006', 'Smartphone', 'Electronics', '1500', NULL),
('P007', 'Shoes', 'Fashion', NULL, 'FootWorks'),
('P008', 'Blender', 'Home appliance', '250', 'KitchenPro'),
('P009', 'Book', 'Stationary', '100', 'EduWorld'),
('P010', 'Smartwatch', 'Electronic', '700', 'TechMart'),
('P011', 'Microwave', 'Home Appliance', '800', 'CookEase'),
('P012', 'Jeans', 'Fashion', '350', 'TrendWear'),
('P013', 'Table Lamp', 'Home Decor', 'two hundred', 'LightWorld'),
('P014', 'Tablet', 'Electronics', '1200', 'TechMart'),
('P015', 'Water Bottle', 'accessories', '100', 'AquaPure'),
('P016', 'Mouse', 'electronic', NULL, 'SoundMax'),
('P017', 'Wallet', 'fashion', '200', 'CarryPro'),
('P018', 'Pen Set', 'Stationary', '80', 'EduWorld'),
('P019', 'Mixer', 'Home appliance', '350', 'KitchenPro'),
('P020', 'Monitor', 'electronic', '1000', 'TechMart');

INSERT INTO Orders VALUES
('O001', 'C001', 'P001', '2024/01/05', '2', '1200', '10', 'north'),
('O002', 'C002', 'P003', '10-01-2024', '1', '850', NULL, 'South'),
('O003', 'C003', 'P002', '2024-01-12', 'three', '450', '0', 'west'),
('O004', 'C004', 'P004', '2024/02/01', '1', '700', NULL, 'east'),
('O005', 'C005', 'P005', '02/10/2024', '2', '300', '5', 'Noth'),
('O006', 'C006', 'P006', '15-02-2024', '1', 'two thousand', '10', 'south'),
('O007', 'C007', 'P007', '03/02/2024', NULL, '650', '0', 'EAST'),
('O008', 'C008', 'P008', '2024-03-08', '1', '400', '5', 'WEST'),
('O009', 'C009', 'P009', '2024/03/12', '3', NULL, '0', 'north'),
('O010', 'C010', 'P010', '20-03-2024', '1', '999', 'fifteen', 'South'),
('O021', 'C010', 'P010', '20-03-2024', '1', '999', 'fifteen', 'South'),
('O011', 'C011', 'P011', '05-04-2024', '1', '1200', '10', 'north'),
('O012', 'C012', 'P012', '2024-04-10', '2', '750', NULL, 'WEST'),
('O013', 'C013', 'P013', '15-04-2024', '3', 'five hundred', '5', 'east'),
('O014', 'C014', 'P014', '2024/05/01', '1', '1500', '10', 'south'),
('O015', 'C015', 'P015', '05/10/2024', '2', '350', '0', 'north'),
('O016', 'C016', 'P016', '20-05-2024', '1', '999', NULL, 'west'),
('O017', 'C017', 'P017', '2024-06-01', '2', '600', '0', 'EAST'),
('O018', 'C018', 'P018', '05-06-2024', '3', '220', '0', 'south'),
('O019', 'C019', 'P019', '2024/06/12', '1', '450', NULL, 'NORTH'),
('O020', 'C020', 'P020', '06/20/2024', '2', '1300', '10', 'west');

select * from orders;
select * from customers;
select * from products;


-- unclean data to clean the data now-- 
set sql_safe_updates=0;
-- here i am clean the all null values to zero-- 

UPDATE Orders SET Discount = 0 WHERE Discount IS NULL;
update orders set quantity=0 where quantity is null;
update orders set price=0 where price is null;
UPDATE Products SET Cost = 0 WHERE Cost IS NULL;
update products set supplier="not there" where supplier is null;
UPDATE Customers SET Age = 0 WHERE Age IS NULL;

-- here i can clean the different kind of citys in original format text-- 
UPDATE Customers SET City = 'Hyderabad' WHERE City IN ('hyd', 'Hyd', 'HYD');
UPDATE Customers SET City = 'Bangalore' WHERE City = 'banglore';
UPDATE Customers SET City = 'Kolkata' WHERE City = 'kolkatta';
UPDATE Customers SET City = 'Delhi' WHERE City = 'delhi'; 

-- here i can update the all upper text to lower and correct text format-- 
UPDATE Customers SET Region = 'North' WHERE LOWER(Region) IN ('north', 'noth', 'nort');
UPDATE Customers SET Region = 'South' WHERE LOWER(Region) IN ('south', 'soth');
UPDATE Customers SET Region = 'East' WHERE LOWER(Region) = 'east';
UPDATE Customers SET Region = 'West' WHERE LOWER(Region) = 'west'; 

--  here i can convert all text numbers in the form of integer form-- 
UPDATE Products SET Cost = 200 WHERE Cost = 'two hundred';
UPDATE Orders SET Price = 2000 WHERE Price = 'two thousand';
UPDATE Orders SET Price = 500 WHERE Price = 'five hundred';
UPDATE Orders SET Discount = 15 WHERE Discount = 'fifteen';
UPDATE Orders SET Quantity = 3 WHERE Quantity = 'three';
UPDATE Customers SET Age = 26 WHERE Age = 'twenty six';
UPDATE Customers SET Age = 30 WHERE Age = 'thirty';

-- here also i am convert the all upper text to lower text and update the correct spelligings-- 
UPDATE Products SET Category = 'Electronics' WHERE LOWER(Category) IN ('electronic', 'electronics');
UPDATE Products SET Category = 'Fashion' WHERE LOWER(Category) IN ('fashion', 'fashon');
UPDATE Products SET Category = 'Home Appliance' WHERE LOWER(Category) = 'home appliance';
UPDATE Products SET Category = 'Stationery' WHERE LOWER(Category) = 'stationary';
update customers set gender="M" where lower(gender) in ("male","Male");
update customers set gender="F" where lower(gender) in ("FEMALE","female","Female");
UPDATE Products SET Category = 'Accessories' WHERE LOWER(Category) = 'accessories';

-- here i can delete all duplicate orders-- 
DELETE FROM Orders
WHERE OrderID NOT IN (
  SELECT MIN(OrderID)
  FROM (SELECT * FROM Orders) AS sub
  GROUP BY CustomerID, ProductID, OrderDate
);

-- here i can modify data types which are not sutabile for that kind of data types-- 
ALTER TABLE Customers MODIFY Age INT;
ALTER TABLE Products MODIFY Cost FLOAT;
ALTER TABLE Orders MODIFY Price FLOAT;
ALTER TABLE Orders MODIFY Quantity INT;
ALTER TABLE Orders MODIFY Discount FLOAT;

select * from customers;















