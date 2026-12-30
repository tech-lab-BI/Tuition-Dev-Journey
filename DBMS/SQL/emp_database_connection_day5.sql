create table test1 (
id int unique,
name varchar2(20)
);

create table test2 (
id int not null,
name varchar2(20)
);

insert into test1 values(1, 'jhon');
insert into test1 values(2, 'mark');
insert into test1 values(3, 'sri');
insert into test1 values(2, 'gene');
insert into test1 values(null, 'gioi');


insert into test2 values(null, 'jhon');
insert into test2 values(2, 'mark');
insert into test2 values(3, 'sri');
insert into test2 values(2, 'gene');

select * from test1;
select * from test2;

--example question
create table emp2 (
id int primary key,
name varchar(10),
salary int,
constraint id_c check(id>0),
constraint name_c check(name like 'A%'),
constraint sal_c check(salary > 0)
);
insert into emp2 values(2, 'Ajhon', 30000);
insert into emp2 values(3, 'Amark', 28000);
insert into emp2 values(7, 'Aman', 35000);
insert into emp2 values(-3, 'Aman', 35000);
insert into emp2 values(9, 'jhon', 30000);
insert into emp2 values(10, 'Amark', -10000);

alter table emp2 drop constraint name_c;
alter table emp2 add constraint name_c check(name = initcap(name));
insert into emp2 values(10, 'Jhon', 33000);
insert into emp2 values(13, 'mark', 39000);

alter table emp2 add city varchar(10);
alter table emp2 add constraint city_c check(city in ('KOLKATA','CENNAI','MUMBAI'));
update emp2 set city='KOLKATA' where id in (2, 10);
update emp2 set city='CENNAI' where id=3;
update emp2 set city='MUMBAI' where id=7;
insert into emp2 values(17, 'Gioi', 39000, 'PUNE');

delete from test2;
delete test1;