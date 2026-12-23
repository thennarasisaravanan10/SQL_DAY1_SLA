use CompanyDB;

create table employee (
    emp_id int primary key,
    emp_name varchar(50),
    sal decimal(10,2),
    dept_id int
);

create table Stud (
    stud_id int primary key,
    stud_name varchar(50),
    age int
);

create table Customer (
    cust_id int primary key,
    cust_name varchar(50)
);

create table orders (
    order_id int primary key,
    customer_id int,
    order_amt decimal(10,2)
);

create table Departments (
    dept_id int primary key,
    dept_name varchar(50)
);

insert into Employee values
(1, 'Ravi', 50000, 101),
(2, 'Arun', 60000, 102),
(3, 'Priya', 75000, 101),
(4, 'Kumar', 45000, 103),
(5, 'Divya', 80000, 102),
(6, 'Suresh', 55000, 101),
(7, 'Anitha', 90000, 103),
(8, 'Rahul', 40000, 102),
(9, 'Meena', 70000, 101),
(10, 'Vijay', 65000, 103);

insert into Stud values
(1, 'Arun', 20),
(2, 'Priya', 22),
(3, 'Karthik', 19),
(4, 'Divya', 24),
(5, 'Ravi', 21),
(6, 'Meena', 23),
(7, 'Suresh', 18),
(8, 'Anu', 25);

insert into Customer Values
(1, 'Arun'),
(2, 'Priya'),
(3, 'Ravi'),
(4, 'Divya'),
(5, 'Kumar'),
(6, 'Meena');

insert into Orders values
(101, 1, 5000),
(102, 2, 8000),
(103, 3, 3000),
(104, 1, 9000),
(105, 4, 12000),
(106, 5, 4000),
(107, 6, 15000),
(108, 2, 7000),
(109, 3, 6000),
(110, 4, 10000);

insert into Departments values
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');

select * from Employee where sal > (select avg(sal) from Employee);

select * from employee;
select max(sal) from Employee where sal < (select max(sal) from Employee);

select * from Stud where age > (select avg(age) from Stud);

select * from Customer where cust_id in (
    select Customer_id from Orders
    where order_amt > (select avg(order_amt) from Orders)
);

select * from Employee where dept_id in (
    select dept_id from Employee where emp_name = 'Ravi'
);
select * from Employee where dept_id in (
    select dept_id  from Employee
    where emp_name = 'Ravi'
) and emp_name <> 'Ravi';

select dept_id, avg(sal) as average_salary
from employee
group by dept_id
having avg(sal) = (
    select max(avg_salary)
    from (
        select avg(sal) as avg_salary
        from employee
        group by dept_id
    ) as temp
);

select * from employee;