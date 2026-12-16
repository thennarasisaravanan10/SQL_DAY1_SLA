use employee;

create table student(
id int,
s_name varchar(30),
email varchar(30),
age int,
city varchar(25),
sal int,
dept varchar(20)
);

insert into student values(1,"Prathika","prathika@gmail.com",23,"Nagai",23000,"IT"),
(2,"Suresh","suresh@gmail.com",25,"Coimbatore",45000,"AI"),
(3,"Thennarasi","thennarasi@gmail.com",22,"Madurai",56000,"CSE");

alter table student modify email varchar(100) null;
alter table student add constraint unique_email unique (email);
alter table student add constraint ch_age check (age > 18);
alter table student modify city varchar(50) default 'Chennai';

select sum(sal) as sum_sal, avg(sal) as avg_sal, count(sal) as count_sal from student;
select dept, max(sal) as max_sal, min(sal) as min_sal, count(*) as tot from student group by dept;

select * from student;