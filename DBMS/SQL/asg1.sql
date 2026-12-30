create table sailor (
sid varchar2(4) primary key,
sname varchar2(15),
mname varchar2(15),
surname varchar2(15),
rating number(2),
age number(3,1),
constraint sid_c check(sid like 's%'),
constraint sname_c check(sname = initcap(sname))
);
create table boat(
bid number(3) primary key,
bname varchar2(10),
color varchar2(6),
constraint bname_c check(bname = lower(bname)),
constraint color_c check(color in ('blue', 'red', 'green'))
);
create table reserve (
sid varchar2(4),
bid number(3),
day date,
foreign key(sid) references sailor(sid),
foreign key(bid) references boat(bid),
constraint day_c check(day<'1-jan-2000'),
--primary key (sid,bid)
);
insert all
into sailor values('s22', 'Fredrico' ,null, 'Robert', 7, 45)
into sailor values('s31', 'Lubber' ,null, 'Sheen', 8, 55.5)
into sailor values('s32', 'Charlotte' ,null, 'Gordin', 8, 25.5)
into sailor values('s58', 'Mary' , 'Beth', 'Lyon', 10, 35)
into sailor values('s64', 'Horatio' ,null, 'Powell', 7, 35.4)
into sailor values('s71', 'Zorba' ,null, 'Alex', 10, 16)
into sailor values('s29', 'Brutus' ,null, 'Slater', 1, 33.8)
into sailor values('s95', 'Deep' , 'Graceb', 'Davis', 3, 63.5)
into sailor values('s74', 'Horatio' ,null, 'Forrest', 9, 35)
into sailor values('s85', 'Sara' , 'Art', 'Powell', 3, 25.5)
into sailor values('s80', 'Deep' , 'Kumar', 'Kumar', 6, 17)
into sailor values('s87', 'Deep' , 'Kumar', 'Jha', 8, 51)
select * from dual;
insert all
into boat values(101, 'interiake', 'blue')
into boat values(102, 'interiake', 'red')
into boat values(103, 'clipper', 'green')
into boat values(104, 'marine', 'red')
select * from dual;
INSERT ALL
INTO RESERVE VALUES ('s22', 101, '10-OCT-98')
INTO RESERVE VALUES ('s22', 103, '10-AUG-98')
INTO RESERVE VALUES ('s22', 102, '10-OCT-98')
INTO RESERVE VALUES ('s22', 104, '10-JUL-98')
INTO RESERVE VALUES ('s31', 102, '11-OCT-98')
INTO RESERVE VALUES ('s31', 103, '11-JUN-98')
INTO RESERVE VALUES ('s31', 104, '11-DEC-98')
INTO RESERVE VALUES ('s64', 101, '09-MAY-98')
INTO RESERVE VALUES ('s64', 102, '09-AUG-98')
INTO RESERVE VALUES ('s74', 103, '09-AUG-98')
INTO RESERVE VALUES ('s80', 102, '07-JUL-98')
INTO RESERVE VALUES ('s87', 101, '08-JUL-98')
INTO RESERVE VALUES ('s87', 102, '12-DEC-98')
SELECT * FROM DUAL;

select * from sailor;
select * from boat;
select * from reserve;
