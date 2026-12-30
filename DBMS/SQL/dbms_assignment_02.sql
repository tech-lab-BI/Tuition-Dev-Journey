create table department(
dept_id int primary key,
dept_name VARCHAR(20)
);
insert all
into department values(101, 'IT')
into department values(102, 'HR')
into department values(103, 'Sales')
into department values(104, 'Marketing')
select * from dual;

create table employee(
emp_id int PRIMARY KEY,
name VARCHAR(20),
dept_id int,
salary int,
age int,
FOREIGN key(dept_id) REFERENCES department(dept_id)
);
insert all
into employee values(1, 'Rahul', 101, 50000, 24)
into employee values(2, 'Priya', 102, 40000, 26)
into employee values(3, 'Amit', 101, 60000, 28)
into employee values(4, 'Neha', 103, 35000, 23)
into employee values(5, 'Karan', 102, 45000, 30)
into employee values(6, 'Sneha', 101, 70000, 27)
into employee values(7, 'Arjun', 103, 30000, 25)
into employee values(8, 'Riya', 101, 55000, 29)
into employee values(9, 'Mohan', 103, 40000, 31)
into employee values(10, 'Anjali', 102, 50000, 22)
select * from dual;

--Q1. Find employees earning between 40,000 and 60,000.
select * from employee where salary between 40000 and 60000;
--Q2. Find the second-highest salary.
select max(salary) from employee where salary < (select max(salary) from employee);
--Q3. Find employees whose names end with 'a'.
select name from employee where name like '%a';
--Q4. Display the top 3 highest-paid employees.
select * from employee
order by salary desc;
limit 3;
--Q5. Find employees older than 25, sorted by age descending.
select * from employee where age > 25 order by age desc;
--Q6. Find total salary paid by each department.
select dept_name, sum(salary) from 
--Q7. Find departments having more than 2 employees.
select dept_name from department where 
--Q8. Find the average salary of employees for each department.
--Q9. Find the department with the lowest average salary.
--Q10. Count employees earning more than the company's average salary.
--Q11. Find employees earning more than the average salary.
--Q12. Find employees earning the maximum salary in their department.
--Q13. Find employees working in departments where the average salary is above 45,000.
--Q14. Find employees who earn more than ALL employees in HR.
--Q15. Find employees who earn more than ANY employee in Sales.
--Q16. Display employee names with their department names.
--Q17. Display all departments, including departments with no employees.
--Q18. Find departments that have no employees.
--Q19. Rank employees based on salary, highest first.
--Q20. Find the highest-paid employee in each department using a CTE.

--NU - 4, 
