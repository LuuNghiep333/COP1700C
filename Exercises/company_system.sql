create database company_system;
use company_system;
create table department
(
DNumber varchar (5) primary key,
DName varchar(100) not null,
Mgr_En varchar(10),
Mgr_Start_End date
);
create table dept_location
(
DNumber varchar(5),
DLocation varchar(100),
primary key (DNumber, DLocation),
foreign key (DNumber) references department(DNumber)
);
create table project
(
PNumber varchar(5) primary key,
PName varchar(50) not null,
PLocation varchar(50) not null,
DNumber varchar(5) not null,
foreign key (DNumber) references department(DNumber)
);
create table employee
(
ENumber varchar(10) primary key,
FName varchar(50) not null,
Minit varchar (2),
LName varchar(50),
BDate date not null,
Address varchar(100) not null,
Gender varchar(10),
Salary int,
Super_ENumber varchar(10),
Dno varchar(5) not null,
foreign key (Dno) references department(DNumber)
);
create table work_on
(
ENumber varchar(10),
PNumber varchar(5),
Hours float,
primary key (ENumber, PNumber),
foreign key (ENumber) references employee(ENumber),
foreign key (PNumber) references project(PNumber)
);
create table dependent
(
ENumber varchar(10),
Dependent_name varchar(100),
Gender varchar(10),
BDate date,
Relationship varchar(50),
primary key (ENumber, Dependent_name),
foreign key (ENumber) references employee(ENumber)
);
alter table department add constraint FK_department_employee foreign key (Mgr_En) references employee(ENumber);
alter table employee add constraint FK_employee foreign key (Super_ENumber) references employee(ENumber);
insert into department (DNumber, DName, Mgr_En, Mgr_Start_End) 
values ('5', 'Research', null, '1988-05-22'),
('4', 'Administration', null, '1995-01-01'),
('1', 'Headquarter', null, '1995-01-01');
insert into dept_location (DNumber, DLocation) 
values ('1', 'Houston'),
('4', 'Stafford'),
('5', 'Bellaire'),
('5', 'Sugarland'),
('5', 'Houston');
insert into project (PNumber, PName, PLocation, DNumber) 
values ('1', 'Product X', 'Bellaire', '5'),
('2', 'Product Y', 'Sugarland', '5'),
('3', 'Product Z', 'Houston', '5'),
('10', 'Computerization', 'Stafford', '4'),
('20', 'Reorganization', 'Houston', '1'),
('30', 'Newbenefits', 'Stafford', '4');
insert into employee (ENumber, FName, Minit, LName, BDate, Address, Gender, Salary, Super_ENumber, Dno)
values  ('123456789', 'John', 'B', 'Smith', '1965-01-09', '734 Fondren, Houston, TX', 'M', 30000, null, '5'),
('333445555', 'Franklin', 'T', 'Wong', '1955-12-08', '638 Voss, Houston, TX', 'M', 40000, null, '5'),
('999887777', 'Alicia', 'J', 'Zelaya', '1968-01-19', '3321 Castle, Spring, TX', 'F', 25000, null, '4'),
('987654321', 'Jennifer', 'S', 'Wallace', '1941-06-20', '291 Berry, Bellaire, TX', 'F', 43000, null, '4'),
('666884444', 'Ramesh', 'K', 'Narayan', '1962-09-15', '975 Fire Oak, Humble, TX', 'M', 38000, null, '5'),
('453453453', 'Joyce', 'A', 'English', '1972-07-31', '5631 Rice, Houston, TX', 'F', 25000, null, '5'),
('987987987', 'Almad', 'V', 'Jabbar', '1969-03-29', '980 Dallas, Houston, TX', 'M', 25000, null, '4'),
('888665555', 'James', 'E', 'Borg', '1937-11-10', '450 Stone, Houston, TX', 'M', 55000, null, '1');
insert into work_on (ENumber, PNumber, Hours) 
values ('123456789', '1', 32.5),
('123456789', '2', 7.5),
('666884444', '3', 40.0),
('453453453', '1', 20.0),
('453453453', '2', 20.0),
('333445555', '2', 10.0),
('333445555', '3', 10.0),
('333445555', '10', 10.0),
('333445555', '20', 10.0),
('999887777', '30', 30.0),
('999887777', '10', 10.0),
('987987987', '10', 35.0),
('987987987', '30', 5.0),
('987654321', '30', 20.0),
('987654321', '20', 15.0),
('888665555', '20', null);
insert into dependent (ENumber , Dependent_name, Gender, BDate, Relationship)
values ('333445555', 'Alice', 'F', '1986-04-05', 'Daughter'),
('333445555', 'Theodore', 'M', '1983-10-25', 'Son'),
('333445555', 'Joy', 'F', '1958-05-03', 'Spouse'),
('987654321', 'Abner', 'M', '1942-02-28', 'Spouse'),
('123456789', 'Abner', 'M', '1942-02-28', 'Spouse'),
('123456789', 'Alice', 'F', '1988-12-30', 'Daughter'),
('123456789', 'Elizabeth', 'F', '1967-05-05', 'Spouse');
update department set Mgr_En = '333445555' where DNumber = '5';
update department set Mgr_En = '987654321' where DNumber = '4';
update department set Mgr_En = '888665555' where DNumber = '1';
update employee set Super_ENumber = '333445555' where ENumber = '123456789' or ENumber = '666884444' or ENumber = '453453453';
update employee set Super_ENumber = '888665555' where ENumber = '333445555' or ENumber = '987654321';
update employee set Super_ENumber = '987654321' where ENumber = '999887777' or ENumber = '987987987';



