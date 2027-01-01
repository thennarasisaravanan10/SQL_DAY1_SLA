use clg;

create table hospi(
doc_name varchar(30),
pat_name varchar(30),
date_of date,
appoint varchar(10)
);

create table gover(
doc_name varchar(30),
appoint varchar(20)
);


delimiter //
create procedure hospital(in d_name varchar(30), in p_name varchar(30) ,in doj date, in appointment varchar(20))
begin
insert into hospi(doc_name,pat_name,date_of,appoint)
value(d_name,p_name,doj,appointment);
select * from hospi where date_of = doj;

end //

delimiter ;

call hospital("Parvathy","Thulasi","2023-05-05","9.05");
call hospital("Ragini","arun","2024-02-05","20.03");
call hospital("Parvathy","Selvi","2023-04-13","7.06");

select * from hospi;

delimiter //
create procedure calling(in d_name varchar(30),in appointment varchar(20))
begin
insert into gover(doc_name,appoint)
values(d_name,appointment);
select * from gover where doc_name=d_name;
end //
delimiter ;
call calling("parvathy","3.02");
call calling("shalini","5.02");

select * from gover;