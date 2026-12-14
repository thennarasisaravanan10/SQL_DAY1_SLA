create database employee;
use employee;

create table employee(
id int,
e_name varchar(30),
sal bigint,
j_d date,
city varchar(30)
);

insert into employee values(
1,"Bharath",25000,"2012-09-23","Chennai"),
(2,"Vidhya",30000,"2015-03-15","Madurai"),
(3,"Mahesh",26000,"2019-04-27","Rameshwaram"),
(4,"Yazhini",34000,"2016-08-14","Theni"),
(5,"Vijay",45000,"2020-05-26","Ranipet");

set sql_safe_updates=0;
update employee set sal=45000 where id=3;
delete from employee where id=5;
alter table employee add exp int;
alter table employee modify column sal decimal(10,2);
select * from employee;

