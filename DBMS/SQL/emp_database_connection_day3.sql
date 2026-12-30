select * from employee;
select * from employee order by salary desc;
select * from employee order by rating desc;
select * from employee order by salary asc;
select * from employee order by city;
select * from employee order by name;
select * from employee order by id asc;

insert all 
    into employee values(11, 'Kumar' ,21000, 'Kolkata' ,3)
    into employee values(17, 'Raj' ,35000, 'Kolkata' ,5)
select * from dual;
select * from employee where city = 'Kolkata' order by salary;
select * from employee where city in ('Kolkata','Chennai') order by salary;
select distinct city from employee;
select count(id) from employee;
select count(id) as count_emp from employee;
select count(unique city) from employee;
select count(*) from employee;
select count(unique city) as total_city from employee;
select count(id) from employee where city in 'Kolkata' and salary>=25000;
select max(salary) from employee where city in 'Kolkata';
select min(salary) from employee where city in 'Kolkata';
select min(salary) from employee;
select sum(salary) from employee where city in 'Chennai';
select avg(salary) from employee;
select min(salary) from employee where rating>= 4;
select count(*),city from employee group by city;
select sum(salary),city,avg(salary),city from employee group by city;
select city,sum(salary) from employee group by city order by sum(salary);
select max(salary),city,min(salary),city,avg(salary),city from employee group by city;
select avg(salary),city from employee group by city order by avg(salary);
select avg(salary),city from employee where city in ('Kolkata','Chennai') group by city ;
select avg(salary),city from employee group by city having city in ('Kolkata','Chennai');
select city,avg(salary) from employee group by city having avg(salary)>=25000;
