-- how to create schema in sql
Create schema ECA

use EcommerceAnalytics;
Go

--first table
CREATE TABLE  ECA.Products( 
ProductID INT IDENTITY(1,1) PRIMARY KEY,
ProductName VARCHAR(200) NOT NULL,
Category VARCHAR(100),
Price DECIMAL(10,2), 
Stock INT,
Rating DECIMAL(3,2),
CreatedDate DATETIME DEFAULT GETDATE() 
);

select * from ECA.Products;

--second table
CREATE TABLE ECA.Customers(  
CustomerID INT IDENTITY(1,1) PRIMARY KEY,
CustomerName VARCHAR(100),
Email VARCHAR(150) UNIQUE, 
MobileNo VARCHAR(15),
City VARCHAR(100),
Country VARCHAR(100),
RegistrationDate DATETIME DEFAULT GETDATE()
); 
select * from ECA.Customers;


--third table
CREATE TABLE ECA.Orders(
OrderID INT IDENTITY(1,1) PRIMARY KEY, 
CustomerID INT,
OrderDate DATETIME DEFAULT GETDATE(),
TotalAmount DECIMAL(12,2), 
FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)
);
select * from ECA.Orders;



--forth table
CREATE TABLE ECA.OrderDetails(
OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
OrderID INT,
ProductID INT,
Quantity INT,
UnitPrice DECIMAL(10,2),
FOREIGN KEY(OrderID) REFERENCES Orders(OrderID),
FOREIGN KEY(ProductID) REFERENCES Products(ProductID)
);
select * from ECA.OrderDetails;



--5th table
CREATE TABLE ECA.Payments( 
PaymentID INT IDENTITY(1,1) PRIMARY KEY, 
OrderID INT, 
PaymentMethod VARCHAR(50),
PaymentStatus VARCHAR(50),
PaymentDate DATETIME DEFAULT GETDATE(),
FOREIGN KEY(OrderID) REFERENCES Orders(OrderID)
);
select * from ECA.Payments;


--6th table
CREATE TABLE ECA.KPI_Summary(
KPIID INT IDENTITY(1,1) PRIMARY KEY,
ReportDate DATE, 
TotalRevenue DECIMAL(12,2), 
TotalOrders INT, 
TotalCustomers INT,
AvgOrderValue DECIMAL(10,2) 
);
select * from ECA.KPI_Summary;

INSERT INTO ECA.Customers
(CustomerName, Email, MobileNo, City, Country)
VALUES
('Aarav Sharma', 'aarav.sharma@gmail.com', '9876543210', 'Delhi', 'India'),
('Priya Verma', 'priya.verma@gmail.com', '9876543211', 'Mumbai', 'India'),
('Rohan Gupta', 'rohan.gupta@gmail.com', '9876543212', 'Bengaluru', 'India'),
('Ananya Singh', 'ananya.singh@gmail.com', '9876543213', 'Lucknow', 'India'),
('Karan Mehta', 'karan.mehta@gmail.com', '9876543214', 'Pune', 'India'),
('Sneha Kapoor', 'sneha.kapoor@gmail.com', '9876543215', 'Chandigarh', 'India'),
('Aditya Jain', 'aditya.jain@gmail.com', '9876543216', 'Jaipur', 'India'),
('Neha Agarwal', 'neha.agarwal@gmail.com', '9876543217', 'Noida', 'India'),
('Rahul Malhotra', 'rahul.malhotra@gmail.com', '9876543218', 'Gurugram', 'India'),
('Isha Bansal', 'isha.bansal@gmail.com', '9876543219', 'Kanpur', 'India');

INSERT INTO ECA.Products
(ProductName, Category, Price, Stock, Rating)
VALUES
('Wireless Mouse', 'Electronics', 799.00, 120, 4.50),
('Bluetooth Headphones', 'Electronics', 2499.00, 80, 4.30),
('Gaming Keyboard', 'Electronics', 1799.00, 60, 4.60),
('Smart Watch', 'Wearables', 3999.00, 45, 4.40),
('Laptop Backpack', 'Accessories', 999.00, 150, 4.20),
('Water Bottle', 'Home & Kitchen', 299.00, 200, 4.10),
('Study Table', 'Furniture', 5499.00, 25, 4.70),
('Office Chair', 'Furniture', 7499.00, 30, 4.50),
('Mobile Charger', 'Electronics', 499.00, 180, 4.00),
('LED Desk Lamp', 'Home & Kitchen', 1299.00, 75, 4.30);


INSERT INTO ECA.KPI_Summary
(ReportDate, TotalRevenue, TotalOrders, TotalCustomers, AvgOrderValue)
VALUES
('2026-06-01', 125000.00, 250, 180, 500.00),
('2026-06-02', 132500.00, 265, 190, 500.00),
('2026-06-03', 118800.00, 240, 175, 495.00),
('2026-06-04', 140400.00, 270, 205, 520.00),
('2026-06-05', 150000.00, 300, 220, 500.00),
('2026-06-06', 156800.00, 320, 230, 490.00),
('2026-06-07', 162500.00, 325, 240, 500.00),
('2026-06-08', 170100.00, 340, 255, 500.29),
('2026-06-09', 180000.00, 360, 270, 500.00),
('2026-06-10', 192500.00, 385, 290, 500.00);


select * from ECA.Products

delete from ECA.Products
where productID=10



