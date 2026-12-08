use CompanyDB;
create table employees1 (emp_id int primary key, emp_name varchar(50) not null, age int, dept varchar(20), salary int, email varchar(30) not null);
insert into employees1 values(101,'Jack',21,'IT',30000,'jack123@gmail.com'),
(102,'Jill',31,'Finance',32000,'jill123@gmail.com'),
(103,'Sam',25,'IT',25000,'sam123@gmail.com'),
(104,'Prem',42,'Marketing',45000,'prem123@gmail.com'),
(105,'Naveen',38,'Technical',55000,'naveen123@gmail.com');
select *from employees1;
select*from employees1 order by emp_name desc;  #order by default it will change in ascending order so we don't have to menton it
select*from employees1 order by emp_name asc,salary desc; #if first condition is satisfied it won't reead the 2nd cond
select*from employees1 order by salary desc,emp_name asc;
select*from employees1 where dept='IT' order by salary desc;

select count(*) from employees1;
select count(emp_name) from employees1;

select sum(salary) from employees1;
select sum(age) from employees1;

select avg(salary) from employees1;
select avg(age) from employees1;

select min(age) from employees1;

select max(salary) from employees1;

select sum(salary) from employees1 where dept='IT';
select max(age) from employees1 where dept='IT';
select count(age) from employees1 where dept='marketing';
select min(age) from employees1 where dept='IT';
select avg(salary) from employees1 where age>=35;
