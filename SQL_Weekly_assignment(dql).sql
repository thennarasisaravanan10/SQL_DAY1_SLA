create database product;
use product;
create table prod(
id int primary key,
p_name varchar(30),
price decimal(10,2),
quan int,
cate varchar(30)
);

insert into prod values(
1, 'Laptop', 55000, 10, 'Electronics'),
(2, 'Mobile', 20000, 15, 'Electronics'),
(3, 'Chair', 2500, 20, 'Furniture'),
(4, 'Table', 4500, 10, 'Furniture'),
(5, 'Keyboard', 800, 25, 'Accessories');

select * from prod;
select * from prod where price > 1000;
select * from prod where cate ="Electronics";
select * from prod where price between 1000 and 3000;
select * from prod order by price desc;