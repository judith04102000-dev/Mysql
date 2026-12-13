create database joins;
use joins;
create table departments (dept_id int primary key, dept_name varchar(50));
create table emmployees(emp_id int primary key, emp_name varchar(50), dept_id int);
insert into departments values (1,'HR'),(2,'IT'),(3,'Sales'),(4,'Marketing'),(5,'Finance');
insert into emmployees values (101,'Arun',1),(102,'Bala',2),(103,'Chitra',3),(104,'Divya',4),(105,'Eswar',null);


#inner join
select e.emp_id,e.emp_name,d.dept_name from emmployees e inner join departments d on d.dept_id =e.dept_id;

#left join
select d.dept_name,e.emp_id,e.emp_name from departments d left join emmployees e on d.dept_id=e.dept_id;

#right join
select e.emp_id,e.emp_name,d.dept_name from departments d  right join emmployees e on e.dept_id=d.dept_id;

# full outer join - union
select e.emp_id,e.emp_name,d.dept_name from departments d left join emmployees e on d.dept_id=e.dept_id
union
select e.emp_id,e.emp_name,d.dept_name from departments d  right join emmployees e on e.dept_id=d.dept_id;


# self join
create table staff (staff_id int primary key, staff_name varchar (50), manager_id int);
insert into staff values (1, 'Jiya', NULL), (2, 'Riya', 1), (3,'Priya',1), (4, 'Kavya',3), (5, 'jaya', 2);
select * from staff;
select s.staff_name as employees, m.staff_name as manager from staff s left join staff m on s.manager_id=m.staff_id;

#cross join
create table colors(color_id int primary key, color_name varchar(20));
create table sizes(size_id int primary key, size_name varchar(20));
insert into colors values(1,'red'),(2,'green'),(3,'blue'),(4,'black'),(5,'white');
insert into sizes values(1,'S'),(2,'M'),(3,'L'),(4,'XL'),(5,'XXL');
select c.color_name ,s.size_name from colors c cross join sizes s;
