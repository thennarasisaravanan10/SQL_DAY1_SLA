create database Arasi;

use Arasi;

create table e(
id int,
e_name varchar(25),
j_d date,
salary decimal(3,2)
);

rename table e to stud;
select * from stud;

alter table emp add ph_numb varchar(10); -- add column
alter table emp rename column ph_numb to ph_no; -- rename column name
alter table emp modify column e_name varchar(50); -- modify column
alter table emp modify column e_name varchar(50) first;
alter table emp modify column e_name varchar(50) after id;
alter table emp drop column ph_no;

insert into emp values(1,"Thennarasi","2020-03-09",3.34);
insert into emp values(2,"	Devarasi","2019-08-13",5.87),
(3,"Ramanan","2010-06-12",8.12);
insert into emp(id,e_name) values(4,"Sinthiya");

select * from stud;
select e_name as e from stud;
select e_name from stud;
select * from stud where id = 3; -- null
select * from stud where id != 3; -- not null dispaly
select e_name,id from stud where id=1;  -- particular column display
select j_d from stud where id=2 and e_name="Devarasi"; -- and
select j_d from stud where id=2 or e_name="Devarasi"; -- or
select j_d from stud where j_d is null;
select j_d from stud where j_d is not null;

set sql_safe_updates=0;
update stud set e_name="Pavi" where id=5;

select * from stud;
rename table stud to s ; -- rename table

alter table s modify column e_name varchar(30); -- modify== datatype only
alter table s change column id i tinyint; -- change column name and datatype

delete from s;
drop table s;
start transaction;
use clg;
insert into s(id,s_name) values(23,"Vaishali");
savepoint insert1;
update s set s_name="Well" where id=25;
savepoint update1;

rollback to update1;
commit;
