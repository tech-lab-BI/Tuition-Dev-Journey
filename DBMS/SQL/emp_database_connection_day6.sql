create table a (
id int,
name varchar2(10),
x int
);
insert all
into a values(1, 'aa', 11)
into a values(2, 'bb', 22)
into a values(3, 'cc', 33)
into a values(4, 'dd', 44)
select * from dual;

create table b (
id int,
name varchar2(10),
y int
);
insert all
into b values(10, 'xx', 21)
into b values(20, 'xy', 22)
into b values(30, 'yx', 33)
into b values(40, 'yy', 42)
select * from dual;

select * from a a1 inner join b b1 on a1.x = b1.y;
select * from a a1 join b b1 on a1.x = b1.y;
select a1.id, a1.name, b1.id, b1.name from a a1 join b b1 on a1.x = b1.y;
select a1.id as id_col, a1.name, b1.id, b1.name from a a1 join b b1 on a1.x = b1.y;
select a.id, a.name, b.id, b.name from a, b where a.x = b.y;

select * from a a1 left outer join b b1 on a1.x = b1.y;
select * from a a1 right outer join b b1 on a1.x = b1.y;
select * from a a1 full outer join b b1 on a1.x = b1.y;

select * from a cross join b;

select * from a a1 full outer join b b1 on a1.x = b1.y where a1.id >= 3;
select * from a a right outer join b b on a.x = b.y;

select * from a where x not in (select y from b);
