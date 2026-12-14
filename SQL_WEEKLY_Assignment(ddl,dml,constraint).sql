create database college;
use college;

create table student(
s_id int primary key,
s_name varchar(50) not null,
age int check (age >=18),
email varchar(100) unique,
dept varchar(25) not null,
ph varchar(10) unique
);

insert into student values(
1,"Aruna",21,"arunadevi@gmail.com","CSE","7010850923"),
(2,"Sachin",19,"sachinkoli@gmail.com","IT","7904166047"),
(3,"Rohith",21,"rohityadhav@gmail.com","AI","9944682249"),
(4,"Shalini",23,"shalini@gmail.com","AI","9150181234"),
(5,"Mohummed",22,"muhammedali@gmail.com","IT","8070165098");

update student set dept="IT" where s_id=1;

select * from student;
 

-- change column name change,datatype and position change
-- modify change datatype and position change