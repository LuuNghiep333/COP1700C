-- Create Store System based on the Project: Gundam Advance Search
create database store_system;
use store_system;

-- Create 6 tables for Store System
-- 2 Tables for Name Declaration
-- Entity: Series
create table series
(
SeriesID varchar(10) primary key,
SeriesName varchar(50),
TimeLine varchar(50)
);
-- Entity: Mecha
create table mecha
(
MechaID varchar(50) primary key,
ModelFrame varchar(50),
MechaName varchar(50),
SeriesID varchar(10),
foreign key (SeriesID) references series(SeriesID)
);
-- 1 Table for The Gundam Place Store’s Management
-- Entity: Product
create table product
(
ProductID varchar(20),
MechaID varchar(20),
Grade varchar (20),
Brand varchar (50),
Price int,
Unit int,
primary key (ProductID, MechaID),
foreign key (MechaID) references Mecha(MechaID)
);

-- 3 Tables for Delivery Process
-- Entity: Shipper
create table shipper
(
ShipperID varchar(10) primary key,
ShipperName varchar(50)
);
-- Entity: Customer
create table customer
( 
CustomerID varchar(50) primary key,
CustomerName varchar(50)
);
-- Entity: Delivery
create table delivery
(
OrderID varchar(10),
CustomerID varchar(50),
ProductID varchar(20),
ShipperID varchar (10),
Quantity int,
Note varchar(10),
primary key (OrderID, CustomerID),
foreign key (ProductID) references Product(ProductID),
foreign key (CustomerID) references Customer(CustomerID),
foreign key (ShipperID) references Shipper(ShipperID)
);

-- Add data in 6 tables
-- Entity: Series, Data Input: 6 Rows
-- References: https://gundam.fandom.com/wiki/Category:Timelines
insert into series (SeriesID, SeriesName, TimeLine)
values
('CE71-A','Gundam Seed Astray','Cosmic Era'),
('AD2307','Gundam 00', 'Anno Domini'),
('CE71','Gundam Seed','Cosmic Era'),
('UC93', 'Char Counterattack','Universal Century'),
('PD323','Iron-Blood Orphans','Post Disaster'),
('UC96','Gundam Unicorn','Universal Century');

-- Entity: Mecha, Data Input: 8 Rows
-- References: https://gundam.fandom.com/wiki/Category:Mobile_Weapons
insert into mecha (MechaID, ModelFrame, MechaName, SeriesID)
values 
('MBF-P02-GARFK','MBF-P02','Gundam Astray Red Frame Kai','CE71-A'),
('ASW-G-35-GH','ASW-G-35','Gundam Hajiroboshi','PD323'),
('MSN-06S-S','MSN-06S','Sinanju','UC96'),
('GN-001-GE','GN-001','Gundam Exia','AD2307'),
('GAT-X105-SG','GAT-X105','Strike Gundam','CE71'),
('ASW-G-35-GM','ASW-G-35','Gundam Marchosias','PD323'),
('MSN-04-SVK','MSN-04','SAZABI Ver.Ka','UC93'),
('MBF-P02-GARF','MBF-P02','Gundam Astray Red Frame','CE71-A');

-- Entity: Product, Data Input: 10 Rows
-- References: https://gundamplacestore.com/collections/gundams
insert into product (ProductID, MechaID, Grade, Brand, Price, Unit)
values
('BAN5061618','MBF-P02-GARF','Rear Grade','Banddai',31.99, 10),
('BANS60424','ASW-G-35-GH','High Grade','Bandai',20.99, 0),
('B02','MSN-06S-S','Master Grade','Takumi Studio',189.98, 0),
('BAN989481','GN-001-GE','Rear Grade','Bandai',31.99, 14),
('BAN228335','MBF-P02-GARFK','Perfect Grade','Bandai',262.95, 0),
('BAN969492','GAT-X105-SG','Rear Grade','Bandai',30.99, 13),
('BAN981597','MSN-06S-S','Master Grade','Bandai',89.99, 6), 
('BAN222249','GN-001-GE', 'Perfect Grade','Bandai',214.99, 0),
('BAN5056750','ASW-G-35-GM','High Grade','Bandai',26.99, 19),
('BAS5055457','MSN-04-SVK','Master Grade','Bandai',114.99, 0);

 -- Entity: Customer, Data Input: 4 Rows
 -- References: YouTube
 insert into customer (CustomerID, CustomerName)
 values
('giosanpedro@gmail.com','Gio San Pedro'),
('bhobbyofficial@gmail.com', null),
('ea.gunpla@gmail.com', null),
('1125634489@qq.com','Jay');

-- Entity: Shipper, Data Input: 4 Rows
-- Shiper ID from https://www.gigacalculator.com/randomizers/random-alphanumeric-generator.php
-- Shipper Name from https://www.name-generator.org.uk/quick/
insert into shipper (ShipperID, ShipperName)
values
('IIJF522917','Jay Lawson'),
('BGAB062203','Amelie Petty'),
('IWFS955980','Blaine Parks'),
('NSHG875522','Evan Lang');

-- Entity: Delivery, Data Input: 8 Rows
-- Order ID from https://www.gigacalculator.com/randomizers/random-alphanumeric-generator.php
insert into delivery (OrderID, CustomerID, ProductID, ShipperID, Quantity, Note)
values
('QKJK9ONYCK','ea.gunpla@gmail.com','BAN228335','IWFS955980',2,'Ordered'),
('V5CPPBTHZJ', '1125634489@qq.com','BAN5061618','IWFS955980',5,'In Process'),
('0UAG3VH4N3','bhobbyofficial@gmail.com','BAN969492','IIJF522917',3,'In Process'),
('QLRR29RPOZ','ea.gunpla@gmail.com','BAN981597','NSHG875522',1,'Completed'),
('HKCW7RRUL8','1125634489@qq.com','BAN5061618','BGAB062203',4,'Returned'),
('TZHBELISAD','bhobbyofficial@gmail.com','BAN969492','NSHG875522',3,'Completed'),
('KCM1110ZPS','giosanpedro@gmail.com','BAN981597','BGAB062203',1,'Returned'),
('01PDDSWJ5B','giosanpedro@gmail.com','BAN969492','IIJF522917',2,'Ordered');

-- Testing 10 select queries 
-- Query 01 - Find total of Gundam: 
-- Include word 'Gundam'
-- Group by TimeLine
select TimeLine, count(MechaName)
from series, mecha
where Mecha.SeriesID = series.SeriesID 
and MechaName like '%Gundam%'
group by TimeLine;

-- Query 02 - Display Product Info: 
-- Product ID, Grade, Product Name, Timeline, Brand, Price (Descending)
-- Product Name is ModelFrame + Mecha Name
select ProductID, Grade, concat(ModelFrame, ' ', MechaName) ProductName, TimeLine, Brand, Price
from product, mecha, series
where product.mechaID = mecha.mechaID 
and Mecha.SeriesID = series.SeriesID
order by price desc;

-- Query 03 - Count Products: 
-- Same Gundam Model Frame
select ModelFrame, count(Unit)
from product, mecha
where product.mechaID = mecha.mechaID 
group by ModelFrame;

-- Query 04 - Find Average of Product Price: 
-- Ordered by Highest Price
-- Group by Series Name
select SeriesName, avg(Price)
from product, mecha, series
where product.MechaID = mecha.MechaID 
and mecha.SeriesID = series.SeriesID
group by SeriesName
order by avg(price) desc;

-- Query 05 - Find Total of Quantity:
-- Delivery Note is Not Returned
-- Group by Grade 
select Grade, Sum(Quantity)
from product, delivery
where delivery.ProductID = product.ProductID 
and not Note = 'Returned'
group by Grade;

-- Query 06 - Find Total of Quantity: 
-- Delivery Note is In Process 
-- Group by Shipper Name
select ShipperName, Sum(Quantity)
from shipper, delivery
where delivery.ShipperID = shipper.ShipperID 
and Note = 'In Process'
group by ShipperName;

-- Query 07 - Find Total of Quantity: 
-- Mecha ID does not include 'GARF', which includes 1 Extra Letter At the Last
-- Group by Product ID, Customer ID
select delivery.productID, delivery.CustomerID, count(orderID), sum(Quantity)
from product, delivery, mecha, customer
where delivery.ProductID = product.ProductID 
and delivery.CustomerID = Customer.CustomerID
and product.MechaID = mecha.MechaID 
and not mecha.MechaID like '%GARF_'
group by delivery.ProductID, delivery.CustomerID;

-- Query 08 - Display Product Info: 
-- Show CustomerID and Product ID with the Least Quantity
-- Include Note is Completed or In Process
-- Group by Product ID
select delivery.CustomerID, delivery.ProductID, Note, Min(Quantity)
from product, delivery, customer
where delivery.customerID = customer.customerID
and delivery.ProductID = product.ProductID
and (Note = 'Completed' or Note = 'In Process')
group by delivery.ProductID;

-- Query 09 - Count Products:
-- Quantity >= 3
-- Count Shippers
-- Group by Delivery Note
select Note, sum(Quantity), count(shipperID)
from delivery, product
where delivery.productID = product.productID
group by Note
having sum(Quantity) >= 3;

-- Query 10 - Find Any Product
-- Pride larger or equal to 30.00
-- Mecha From Universal Century
select ProductID, concat(ModelFrame, ' ', MechaName) ProductName, Price
from product, mecha
where price > 30.00
and product.MechaID = mecha.MechaID
and product.MechaID = any
(select MechaID
from mecha, series
where mecha.SeriesID = series.SeriesID 
and TimeLine = 'Universal Century');
