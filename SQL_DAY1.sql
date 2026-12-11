Create database Clg;
use clg;

create table emp(
id int primary key,
s_name varchar(25),
age tinyint,
dept varchar(25),
gender char(1)
);

select * from emp;

insert into emp values(
1,"Thennarasi",22,"CSE","F"),
(2,"Phaviya",23,"IT","F");

-- 1 enable   0 disable
drop table emp;