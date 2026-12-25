-- Practice questions 

use batch;

-- create
create table student(
s_id int,
s_name varchar(30),
age int,
dept varchar(20)
);

create table orders(
o_id int,
cus_name varchar(30),
amt int,
od date);

create table product(
prod_id int primary key,
prod_name varchar(30) not null
);

-- insert 
insert into student values(101,"Ajay",21,"IT"),
(102,"Shalini",23,"AI"),
(103,"Prabakaran",22,"IT"),
(104,"Ranjith",25,"CSE"),
(105,"Gokul",23,"CSE");

insert into orders values
(1, 'arun', 1500, '2025-01-10'),
(2, 'bala', 2500, '2025-01-12'),
(3, 'charan', 3000, '2025-01-15'),
(4, 'deepa', 1800, '2025-01-18'),
(5, 'eshwar', 4500, '2025-01-20'),
(6, 'fathima', 2200, '2025-01-22'),
(7, 'ganesh', 5000, '2025-01-25'),
(8, 'harini', 3500, '2025-01-28'),
(9, 'karthik', 1200, '2025-02-01'),
(10, 'lakshmi', 4000, '2025-02-05');

insert into product values
(101, 'laptop'),
(102, 'mobile'),
(103, 'keyboard'),
(104, 'mouse'),
(105, 'mouse'),
(106, 'printer'),
(107, 'laptop'),
(108, 'printer'),
(109, 'keyboard'),
(110, 'mobile');

-- update
set sql_safe_updates=0;
update student set age=25 where s_id=101;
select * from student;
update orders set amt=amt+10;
select * from orders;
update student set dept="cse" where age>22;
-- alter --> add,drop,modify,rename,change
alter table student add column email varchar(50);
alter table orders change column amt hold decimal(10,2);
alter table student drop column email;

-- delete --> delete the particular data by using where
delete from student where age <18;
delete from orders where o_id=5;
delete from student where dept=null;

-- truncate -> remove all rows but keep table structure
truncate table orders;
truncate table product;
select * from product;

-- drop -> entirely deleted
drop table orders;
drop database batch;

-- constraints -->primary key,auto increment, null/not null, check,unique,default,foreign key
create database batch;
use batch;
create table users(
u_id int primary key,
u_name varchar(30) unique,
pass varchar(10) not null
);
drop table employee;

-- salary int constraint name check(condition)
create table employee(
e_name varchar(30) primary key,
sal int constraint age_check check(sal>1000)
);
-- drop the primary key
alter table employee drop primary key;

insert into employee values("Thennarasi",70000),
("pooja",35000),
("Amithra",230000);

-- aggregation function
create table student(
id int,
s_name varchar(30),
dept varchar(25),
age int
);

insert into student values
(1, 'arun', 'it', 20),
(2, 'bala', 'cse', 21),
(3, 'charan', 'ai', 22),
(4, 'deepa', 'it', 19),
(5, 'eshwar', 'cse', 20),
(6, 'fathima', 'ai', 21),
(7, 'ganesh', 'it', 22),
(8, 'harini', 'cse', 19),
(9, 'karthik', 'ai', 20),
(10, 'lakshmi', 'it', 21);

select * from student;
select avg(age) as avg_age from student;
select max(age) from student;
select id,sum(age) as tot from student group by id; 
-- idk 125 line
select dept,count(dept) as each_dept from student group by dept;

