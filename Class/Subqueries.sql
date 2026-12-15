use joins;
create table employ(emp_id int primary key, emp_name varchar(30),dept_name varchar(30),salary int);
insert into employ values(101, 'Arun', 'IT', 50000),
(102, 'Priya', 'HR', 30000),
(103, 'Kumar', 'Finance', 45000),
(104, 'Divya', 'IT', 60000),
(105, 'Ravi', 'HR', 35000),
(106, 'Sneha', 'Finance', 40000),
(107, 'Manoj', 'IT', 55000);

create table dept(dept_id int primary key, dept_name varchar(30));
insert into dept values(1,'IT'),(2,'HR'),(3,'Finance');

# Find Employees whose salary is greater than average salary
select avg(salary) as Average_Salary from employ;
select emp_name,salary from employ where salary>45000;

#Single Row Subquery
#instead of writing two queries we are combining it as single query using netsed
select emp_name,salary from employ where salary> (select avg(salary) as Average_Salary from employ);

#Multiple Row Subquery (IN, ANY, ALL)

#IN
# Find employees who belongs to HR and IT dept id
select emp_name,dept_name from employ where dept_name in(select dept_name from dept where dept_name in('HR','IT'));
select emp_name,dept_name from employ where dept_name in(select dept_name from dept where dept_id in(1,2));

#ANY - any one condition is true
# Find employees who salary is greater than any employee in hr department
select * from employ where salary > any(select salary from employ where dept_name='HR');
# The inner query retrieves the salaries of employees working in HR dept
select salary from employ where dept_name='HR';

#ALL - All condition must be true
select * from employ where salary > all(select salary from employ where dept_name='HR');

#Find employees whose salary is less than atlease one employee in the IT dept
select * from employ where salary < any(select salary from employ where dept_name='IT');
select * from employ where salary < all(select salary from employ where dept_name='IT');

#Find employees who works in the same dept as manoj
select * from employ where dept_name = (select dept_name from employ where emp_name = 'Manoj');

