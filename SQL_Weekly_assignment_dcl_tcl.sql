create database bank;
use bank;
create table acc (
    id int primary key,
    holder varchar(50),
    bal decimal(10,2),
    bran varchar(50)
);

grant select,insert on acc to "mysqlclient";
revoke insert on acc from "mysqlclient";

start transaction;
insert into acc values(
1,"Arun",25000,"Madurai"),
(2,"Priya",34000,"Coimbatore");

savepoint s;
update acc set bal=45000 where id=1;
rollback to s;
select * from acc;
commit;

select * from acc;