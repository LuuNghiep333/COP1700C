create database grading_system;
use grading_system;
create table faculty (
fID varchar(5) primary key, 
fName varchar(45) not null); 
create table students (
stID varchar(5) primary key, 
lastName varchar(45) not null, 
firstName varchar(45) not null, 
fID varchar(5), 
foreign key (fID) references faculty(fID));
create table sub (
subID varchar(5) primary key,
subName varchar (45) not null,
fID varchar(5) not null,
foreign key (fID) references faculty(fID));
create table result (
stID varchar(5) not null,
subID varchar(5) not null,
grade int,
primary key (stID, subID),
foreign key (stID) references students(stID),
foreign key (subID) references sub(subID));
insert into faculty (fID, fName) values ('IT', 'Imformation_Technology'), 
('FL', 'Foreign_Langueges'), 
('FF', 'Finance');
insert into students (stID, lastName, firstName, fID) values ('S1', 'Hansen', 'Ola', 'IT'), 
('S2', 'Svendson', 'Tove', 'IT'),
('S3', 'Pettersen', 'Kari', 'FL'),
('S4', 'Mary', 'Ola', 'FL');
insert into sub (subID, subName, fID) values ('DB', 'Database', 'IT'),
('CP', 'CProgramming', 'IT'),
('EL', 'EngLish', 'FL'),
('AC', 'Accounting', 'FF');
insert into result (stID, subID, grade) values ('S1', 'DB', 9),
('S1', 'CP', 8),
('S1', 'EL', 9),
('S2', 'DB', 7),
('S2', 'CP', 9),
('S2', 'EL', 4),
('S3', 'DB', 5),
('S3', 'EL', 8),
('S3', 'CP', 2);
update sub set subName = 'Database Design' where (subID = 'DB');
-- delete from result where (grade < 5);
select * from students;
select * from faculty;
select stID, subID, grade from result;
select stID, lastName, fID from students where fID ='IT';
select subID, subName from sub where subID = 'CP';
select * from result where grade > 8 and subID = 'DB' or stID = 'S2';

select students.stID, firstName, lastName, sub.subID, subName, grade
from result, students, sub 
where grade >= 8 and students.stID = result.stID and sub.subID = result.subID;

select stID, grade from result where stID = 'S1' or grade > 8;

select students.stID, lastName, fName, subName, grade
from students, faculty, sub, result 
where students.stID = result.stID and students.fID = faculty.fID and result.subID = sub.subID and grade > 5 and students.fID = 'IT';

select *
from students
where not fID = 'IT';

select * 
from result
order by grade desc, stID;
insert into students (stID, lastName, firstName, fID) values ('S5', 'Sa', 'Kari', 'IT');

select *
from students
where lastName like 'S_';

select *
from students
where lastName like 'S%';

select stID, subID
from result
where grade between 2 and 6;
select max(grade)
from result;
select min(grade)
from result;
select sum(grade)
from result;

select count(grade)
from result;
select min(grade) ,max(grade), avg(grade)
from result;
select stID, avg(grade)
from result
group by stID;

select stID, max(grade)
from result
group by stID;
select stID, min(grade)
from result
group by stID;

select stID, lastname
from students
where stID in ('S1','S3');
select stID, lastname
from students
where stID not in ('S1','S3');

select faculty.fID
from faculty
where fID in
(select students.fID
from students);

select faculty.fID
from faculty, students
where faculty.fID = students.fID;

select distinct faculty.fID
from faculty, students
where faculty.fID = students.fID;

select faculty.fID
from faculty
where faculty.fID not in
(select students.fID
from students);

select stID, subID, grade
from result
where grade = 
(select max(grade) from result);

select stID, avg(grade)
from result
group by stID
having avg(grade) >= 
(select avg(grade) 
from result 
group by stID 
order by avg(grade) desc 
limit 1);

select stID, avg(grade)
from result
group by stID
having avg(grade) in
(select avg(grade) 
from result 
group by stID 
order by avg(grade) desc 
limit 1);














