Create database Clg;
use clg;

create table e(
id int primary key,
s_name varchar(25),
age tinyint,
dept varchar(25),
gender char(1)
);

select * from e;

insert into e values(
1,"Thennarasi",22,"CSE","F"),
(2,"Phaviya",23,"IT","F");

alter table e add column ph_no varchar(10);
desc e;
update e set age =27 where id=1; -- where after primary key

set sql_safe_updates = 0; -- disabled without primary key and unique key
update e set id= 3 where s_name="Thennarasi";
-- 1 enable   0 disable

alter table e add email varchar(50);
alter table e add s_date date;
alter table e modify id int not null auto_increment;
insert into e(email,s_date) values(
'the@gmail.com', "2020-12-12"),
('paviya@gmail.com', "2017-02-07");


insert into e (id,email,s_date) values(
3,"queen@gmail.com","2024-04-02"),
(7,"pavi@gmail.com","2012-03-03");
select * from e;

select id from e where s_name="Thennarsi";

select * from e where id=1;
select* from e where id=3;

drop table emp;