create database hospital;
use hospital;

create table pati (
    id INT PRIMARY KEY,
    p_name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 1 AND age <= 120),
    email VARCHAR(100) UNIQUE,
    fees DECIMAL(10,2) DEFAULT 500.00
);

insert into pati values
(101, 'Arun', 25, 'arun@gmail.com', 1000),
(102, 'Priya', 30, 'priya@gmail.com', 1500),
(103, 'Karthik', 40, 'karthik@gmail.com',2000),
(104, 'Divya', 35, 'divya@gmail.com',1200),
(105, 'Rahul', 28, 'rahul@gmail.com', DEFAULT);

select * from pati;

update pati set age=37 where id=104;
delete from pati where id=105;
select * from pati where fees>1200;
