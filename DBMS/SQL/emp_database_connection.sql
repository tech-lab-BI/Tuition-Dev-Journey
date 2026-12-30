create table employee
( id int,
name VARCHAR(20),
salary int
);
select * from employee;
select name, salary from employee;
select * from emp;
create table emp1 as select empno, ename, sal from emp;
select * from emp1;
create table emp2 as select * from emp;
select * from emp2;
rename emp1 to employee1;
rename emp2 to employee2;
drop table employee1;
delete employee2;


select * from employee;
insert into employee(id, name, salary)
values (2, 'mark', 23000);
INSERT all
into employee values(1, 'jhon', 10000)
into employee values(2, 'mark', 23000)
into employee values(4, 'gioi', 23000)
into employee values(7, 'Bikash', 25000)
into employee values(5, 'Sri', 30000)
select * from dual;
select * from employee;
select * from employee where salary > 20000
