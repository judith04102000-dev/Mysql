use CompanyDB;
create table emp(emp_id int primary key, emp_name varchar(50) not null, age int check(age>=18), 
dept varchar(50) default 'Not Assigned', salary int check(salary>0), city varchar(30), joining_date date);
insert into emp(emp_id,emp_name,age,salary,city,joining_date) values(101,'Jack',21,30000,'Chennai','2024-05-15'),
(102,'Jill',31,32000,'Chennai','2024-06-15'),
(103,'Sam',25,25000,'Salem','2023-02-23'),
(104,'Prem',42,45000,'Coimbatore','2024-05-20'),
(105,'Naveen',38,55000,'Chennai','2025-06-15'),
(106,'Janet',41,70000,'Chennai','2026-05-26'),
(107,'Sona',23,52000,'Kancheepuram','2026-05-02'),
(108,'Kuhu',36,65000,'Coimbatore','2021-05-10'),
(109,'Pihu',18,45000,'Trichy','2020-07-15'),
(110,'Priya',38,57000,'Trichy','2019-05-17');
select*from emp;
update emp set salary=45000 where emp_id=105;

delete from emp where emp_id=110;

select* from emp where salary>30000;

update emp set dept='IT' where city='chennai';

select * from emp where dept='IT' and city='chennai';

select * from emp order by salary desc;

select count(dept) from emp;

select max(salary) from emp;
select min(salary) from emp;
select avg(salary) from emp;

select avg(salary) from emp where dept='IT';

select dept,salary from emp where salary>45444;

select * from emp where salary>=50000;
