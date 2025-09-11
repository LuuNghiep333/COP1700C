create database store;
use store;
create table customer
( 
CustomerID varchar (10) primary key, 
CustomerName varchar (50),
ContactName varchar (50),
Address varchar (50),
PostalCode varchar (20),
Country varchar (20)
);
create table supplier
(
SupplierID varchar(10) primary key,
SupplierName varchar(50),
Address varchar(50)
);
create table shipper
(
ShipperID varchar(10) primary key,
ShipperName varchar(50),
Phone varchar(50)
);
create table orders
( 
OrderID varchar (10) primary key, 
CustomerID varchar (10),
EmployeeID varchar (50),
OrderDate date,
ShipperID varchar(10),
foreign key (CustomerID) references customer(CustomerID),
foreign key (ShipperID) references shipper(ShipperID)
);
create table product
(
ProductID varchar (10) primary key,
ProductName varchar(50), 
SupplierID varchar(5),
Unit varchar(50),
Price float,
foreign key (SupplierID) references supplier(SupplierID)
);
create table order_details
(
OrderDetailID varchar(10) primary key,
OrderID varchar (150),
ProductID varchar (10),
Quatintity int,
foreign key (OrderID) references Orders(OrderID)
);
alter table customer add column City varchar (50);

insert into customer (CustomerID, CustomerName, ContactName, Address, PostalCode, Country, City) 
values ('C1', 'Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', '12209' , 'German', 'Berlin'),
('C2', 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constituci6n 2222', '05021' ,'Mexico', 'Mexico D. F.'),
('C3', 'Antonio Moreno Tarqueria', 'Antonio Moreno', 'Mataderos 2312', '05023' ,'Mexico', 'Mexico D. F.'),
('C4', 'Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'WA1 1DP' ,'UK', 'London'),
('C5', 'Berglunds snappkop', 'Christina Berglunds', 'Bergursvagen 8', 'S-958 22' ,'Sweden', 'Luleg');

insert into supplier (SupplierID, SupplierName, Address)
values ('S1', 'Blauer See Delikatessen', 'Forsterstr. 57'),
('S2', 'Blondel pere et fils', '24 place Kleber'),
('S3', 'Bolido Comidas preparadas', 'C/ Araquil'),
('S4', 'Bon app', '12 rue des Bouchers'),
('S5', 'Bottom-Dollar Marketse', '23 Tsawassen Blvd.');

insert into shipper (ShipperID, ShipperName, Phone)
values ('1', 'Speedy Express', '(503) 555-9831'), 
('2', 'United Package', '(503) 555-3199'),
('3', 'Feferal Shipping', '(503) 555-9931');

insert into orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
values ('10278', 'C5', 'S1', '1996-08-12', '2'),
('10280', 'C5', 'S2', '1996-08-14', '1'),
('10308', 'C2', 'S3', '1996-09-18', '3');

insert into product (ProductID, ProductName, SupplierID, Unit, Price)
values ('P1', 'Chais', 'S1', '10 boxes x 20 bags', 18),
('P2', 'Chang', 'S1', '24-12 oz bottles', 19),
('P3', 'Aniseed Syrup', 'S2', '12-550 ml bottles', 10),
('P4', 'Chef Antons Cajun Seasoning', 'S2', '48-6 oz jars', 22),
('P5', 'Chef Antons8s Gumbo Mix', 'S3', '36 boxes', 21.35);
insert into order_details (OrderDetailID, OrderID, ProductID, Quatintity)
values ('1', '10278', 'P1', 12),
('2', '10278', 'P2', 10),
('3', '10278', 'P2', 5),
('4', '10280', 'P4', 9),
('5', '10280', 'P1', 40),
('6', '10308', 'P4', 50),
('7', '10308', 'P5', 10);

select * 
from customer 
where Country = 'Mexico';

select ProductID, ProductName, SupplierName 
from product, supplier 
where Product.SupplierID = Supplier.SupplierID;

select OrderID, Sum(Quatintity) 
from order_details 
group by OrderID;

select * from product 
where ProductName like 'C%';

select Product.SupplierID, SupplierName, count(Unit) 
from supplier, product 
where Product.SupplierID = Supplier.SupplierID
group by Product.SupplierID;

select max(Quatintity), min(Quatintity), sum(Quatintity) 
from order_details;






