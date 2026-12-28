use pandian_stores;
create table Employee (
    e_id int primary key,
    e_name varchar(50),
    dept_id int,
    salary decimal(10,2)
);

insert into Employee values
(1, 'Pavithra', 101, 25000),
(2, 'Janani', 101, 30000),
(3, 'Charan', 102, 35000),
(4, 'Hema', 102, 40000),
(5, 'Ezhil', 101, 45000);

delimiter //

create procedure deptdetail(in did int)
begin
    select
        count(*) as tot_emp,
        avg(salary) as avg_sal,
        max(salary) as high_sal
    from employee
    where dept_id = did;
end //

delimiter ;

call deptdetail(101);
-- 2. insert,display,delete by stored procedure
delimiter //

create procedure insertemployee(in eid int,in ename varchar(50),in deptid int,in sal decimal(10,2))
begin
    insert into employee
    values (eid, ename, deptid, sal);
end //

delimiter ;

call insertemployee(1, 'Arun', 101, 25000);
call insertemployee(2, 'Bala', 102, 30000);
call insertemployee(6, 'Megna', 101, 35000);

delimiter //

create procedure displayemployee()
begin
    select * from employee;
end //

delimiter ;

call displayemployee();

delimiter //

create procedure del_employee(
    in empid int
)
begin
    delete from employee
    where e_id = empid;
end //

delimiter ;

call del_employee(2);
call displayemployee();



