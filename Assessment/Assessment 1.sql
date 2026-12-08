#Question 1

create database CompanyDB;
use CompanyDB;
create table employees(employee_id int, employee_name varchar(50), age int, department varchar(30), salary decimal(10,2));
select * from employees;
insert into employees values (001, "Sham", 24, "HR", 35000.00),
(002, "Justin", 27, "HR", 47000.00),
(003, "Preethi", 20, "IT", 25000.00),
(004, "Janet", 42, "Finance", 60000.00),
(005, "Supriya", 35, "Marketing", 50000.00);

#Question 2

use CompanyDB;
alter table employees add email varchar(100);
alter table employees add joining_date date;
select * from employees;
alter table employees modify employee_name varchar(100);
describe employees;
alter table employees rename column department to department_name;

#Question 3

create database college1;
use college1;
create table students(student_id int, student_name varchar(50), course varchar(50),  marks int, city varchar(30));
select * from students;
insert into students values (001, "Sham", "Physics", 95, "chennai"),
(002, "Justin", "Computer", 98, "kerala"),
(003, "Preethi", "Chemistry", 60, "chennai"),
(004, "Janet", "Physics", 72, "kerala"),
(005, "Supriya", "English", 85, "coimbatore");
update students set course="Gen AI" where student_name="Sham";
update students set  marks =89 where course = "computer";
update students set  marks =100 where course = "english";
update students set  city ="Tirunelveli" where student_id = 003;

#Question 4

use college1;
create table products(product_id int, product_name varchar(50), category varchar(30), price decimal(10,2), stock_quantity int);
insert into products values(101, "Laptop", "Electronics", 55000.00, 10),
(102, "Mouse", "Accessories", 450.50, 50),
(103, "Keyboard", "Accessories", 1200.00, 30),
(104, "Mobile Phone", "Electronics", 25000.00, 15),
(105, "Office Chair", "Furniture", 7500.00, 20);
select * from products;
update products set price=1400 where product_name="Keyboard";
update products set stock_quantity=60 where product_name="Mouse";
update products set stock_quantity=9 where product_name="Laptop";
delete from products where product_name="Mobile Phone";

#Question 5

create database TrainingDB;
use TrainingDB;
create table Courses( course_id int, course_name varchar(50), duration int, course_fees decimal(10,2));
insert into courses values(101, "Python", 3, 55000.00),
(102, "Mysql", 6, 45050.00),
(103, "Java", 4, 12000.00),
(104, "C", 3, 25000.00),
(105, "C++", 3, 7500.00);
select* from courses;
rename table courses to course_details;
select * from course_details;
alter table course_details add trainer_name varchar(50);
create table old_courses( course_id int, course_name varchar(50), duration int, course_fees decimal(10,2));
select* from old_courses;
insert into old_courses values(101, "Python", 3, 55000.00),(102, "Mysql", 6, 45050.00),
(103, "Java", 4, 12000.00),
(104, "C", 3, 25000.00),
(105, "C++", 3, 7500.00);
truncate table old_courses;
drop table old_courses;
show tables;



