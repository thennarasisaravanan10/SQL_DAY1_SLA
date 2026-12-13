Use clg;

create table student(
id int primary key,
s_name varchar(25),
age int,
dept varchar(25),
city varchar(30)
);

insert into student values(
1,"Giri",13,"C","Madurai"),
(2,"Maha lakhmi",14,"Python","Coimbatore"),
(3,"Safeeq",17,"C","Chennai"),
(4,"Abinaya",13,"Java","Sivakaasi"),
(5,"Mithra",16,"Python","Nagapattinam");

update student set dept= "Java" where id=1;

delete from student where id=5;

select * from student;