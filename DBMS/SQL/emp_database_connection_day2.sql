select * from employee;
select * from employee
where salary > 20000 and salary < 30000;
select name from employee
where salary < 11000 or salary > 29000;
select id as emp_id, name as emp_name from employee;
select id as emp_id , name as emp_name from employee
where salary > 20000 and salary <= 25000;
insert all
into employee values(6, 'James', 27000)
into employee values(9, 'Major', 33000)
into employee values(13, 'Gene', 38000)
select * from dual;
select * from employee
where name like 'J%' or name like 'j%';
select * from employee
where name like '%i';
select name as emp_name from employee
where name like '%a%';
select name as emp_name from employee
where name like '%ka%';
select * from employee where salary between 23000 and 30000;
select * from employee where salary in (23000, 30000);
select * from employee where salary not in (23000, 30000);
alter table employee add city varchar(30);
alter table employee add rating int;
alter table employee rename column city to emp_city;
alter table employee rename column emp_city to city;
alter table employee drop column rating;

alter table employee modify rating varchar2(20);
alter table employee modify rating varchar2(5);
alter table employee modify name varchar2(7);
update employee set rating=4, city='kolkata';
update employee set rating=5 where salary between 30000 and 40000;
update employee set rating=4 where salary between 25000 and 29999;
update employee set rating=3 where salary between 20000 and 24999;
update employee set rating=2 where salary between 10000 and 20999;
update employee set rating=1 where salary < 10000;

update employee set city='chennai';
update employee set city='Bangalore' where name like 'J%' or name like 'j%';
update employee set city='Mumbai' where name like 'M%' or name like 'm%';
update employee set city='Kolkata' where name like '%I' or name like '%i';
