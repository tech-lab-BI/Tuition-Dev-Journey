create table student1 (
roll int primary key,
name varchar(10),
marks int
)
insert into student1 values(2, 'jhon', 75);
insert into student1 values(2, 'mark', 80);
insert into student1 values(3, 'gene', 95);
select * from student1;
drop table student1;
create table student1 (
roll int,
name varchar(10),
marks int,
primary key(roll)
);
insert into student1 values(2, 'jhon', 75);
insert into student1 values(2, 'mark', 80);
insert into student1 values(3, 'gene', 95);
select * from student1;
drop table student1;
--set primary key in existing table
create table student1 (
roll int,
name varchar(10),
marks int
);
alter table student1 add constraint p_k primary key(roll);
insert into student1 values(2, 'jhon', 75);
insert into student1 values(2, 'mark', 80);
insert into student1 values(3, 'gene', 95);
insert into student1 values(5, 'gioi', 90);
delete from student1 where name='mark';
select * from student1;
drop table student1;
alter table student1 drop constraint p_k;
insert into student1 values(2, 'mark', 80);
--foreign key
create table department (
dept_id int  primary key,
name varchar2(10)
);
create table student (
roll int,
name varchar2(10),
marks int,
dept int,
primary key(roll),
foreign key(dept) REFERENCES department(dept_id)
);
insert into department values(22, 'IT');
insert into department values(33, 'ECE');

insert into student values(2, 'jhon', 75, 22);
insert into student values(3, 'mark', 80, 33);
insert into student values(4, 'gene', 95, 22);
insert into student values(5, 'gioi', 90, 33);
insert into student values(6, 'sri', 73, 11);

select * from student;
select * from department;

