use task;
create table employees1(emp_id int primary key, emp_name varchar(50), department varchar(30), 
salary decimal(10,2), joining_date date, email varchar(100), mark int);
insert into employees1 values(101,'Jack',null,30000.00,'2024-05-15','abc@gmail.com',30000),
(102,'Jill','Finance',32000.50,'2024-06-15','xyz@gmail.com',68),
(103,'Sam',null,75,'2023-02-23','dsfg@gmail.com',75),
(104,null,'IT',45000.10,'2024-05-20','ARUN@gmail.com',94),
(105,'Naveen','Sales',null,'2025-06-15','cgbh@gmail.com',82);

select emp_name,mark, case when mark>=50 then 'pass' else 'fail' end as result from employees1;  #casewhen
select emp_name,mark, case when mark>90 then 'Excellent'
when mark>80 then 'Very Good'
when mark>60 then 'Good'
else 'Fail' 
end as Result from employees1;

select coalesce (null,'hello','mysql');              #coalesce
select emp_name, coalesce(department,salary) as result from employees1;

select nullif(10,10);              #nullif
select nullif(10,15);
truncate table employees1;
select nullif(salary,mark) as result from employees1;
select salary,mark, nullif(salary,30000) as result from employees1;

select emp_name,ifnull(emp_name,'kavya') as result from employees1;          #ifnull