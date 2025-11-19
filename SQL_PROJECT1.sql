------------------------RETAIL SALES ANALYSIS SYSTEM-----------------
create database retailsales
use retailsales
------1.Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);
-- ---2.Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(20)
);
-----3.Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
-----4.Order Items Table
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

------insert into products 
INSERT INTO Products (ProductName, Category, Price) VALUES
('Laptop', 'Electronics', 55000),
('Mobile', 'Electronics', 15000),
('Headphones', 'Accessories', 2000),
('Keyboard', 'Accessories', 800);
------insert into customers
INSERT INTO Customers (CustomerName, City, Phone) VALUES
('Ravi Kumar', 'Hyderabad', '9876543210'),
('Anjali Sharma', 'Chennai', '9988776655'),
('Suresh Reddy', 'Bangalore', '8877665544');
------insert into orders
INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2025-01-01'),
(1, '2025-01-15'),
(2, '2025-02-01'),
(3, '2025-02-10');
--------insert into orderitems
INSERT INTO OrderItems (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), 
(1, 3, 2),
(2, 2, 1),
(3, 2, 2),
(4, 1, 1),
(4, 4, 3);
----------------------------------------------------------------------
------fetching data from all the tables---
select * from Products
select * from Customers
select * from orders
select * from orderitems 
-------------------------queries-----------------------
---Total Sales Revenue
select sum(p.price*oi.quantity) from products as p inner join orderitems as oi on p.productid=oi.productid
-------Find Total Orders Made by Each Customer
select c.customername,c.customerid,count(o.orderid) as total_orders from customers as c left join orders as o on c.customerid=o.customerid group by c.customername,c.customerid
------Best-Selling Product
select Top 1 p.productname,sum(p.price*oi.quantity) as top_product from products as p inner join orderitems as oi on p.productid=oi.productid group by p.productname order by top_product desc
------Revenue by Product Category
select p.category,sum(p.price*oi.quantity) from products as p inner join orderitems as oi on p.productid=oi.productid group by p.category
-------Monthly Sales Report
select o.orderdate,sum(p.price*oi.quantity) as monthly_sales from orders as o inner join orderitems as oi on o.orderid=oi.orderid inner join products as p on p.productid=oi.productid group by o.orderdate 
--------List of Customers Who Purchased Electronics Only
select c.customername from customers as c inner join orders as o on c.customerid=o.customerid inner join orderitems as oi on oi.orderid=o.orderid inner join products as p on p.productid=oi.productid where p.category='electronics'
----Average Order Value
select avg(ordervalue) as averageorder from(select o.orderid,sum(p.price*oi.quantity) as ordervalue from orders as o inner join orderitems as oi on o.orderid=oi.orderid inner join products as p on p.productid=oi.productid )as ordertotals
-------Most Valuable Customer (Highest Spender)
select top 1 c.customername,sum(p.price*oi.quantity) from customers as c inner join orders as o on c.customerid=o.customerid inner join orderitems as oi on oi.orderid=o.orderid inner join products as p on p.productid=oi.productid group by c.customername
---------Show Orders with Total Amount
select o.orderid,c.customername,sum(p.price*oi.quantity) from orders as o inner join customers as c on o.customerid=c.customerid inner join orderitems as oi on oi.orderid=o.orderid inner join products as p on p.productid=oi.productid group by o.orderid,c.customername
--------------Customers With No Orders
select customername from customers where customerid not in(select customerid from orders)
------queries for retrieving all the tables 
select * from products 
select * from customers
select * from orders
select * from orderitems