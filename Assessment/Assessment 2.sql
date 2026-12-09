# Task 1 - Employee Performance Management System
create database task;
use task;
create table employees(emp_id int primary key, emp_name varchar(50) not null, dept varchar(30), 
salary decimal(10,2), joining_date date, city varchar(30));
insert into employees values(101,'Jack','IT',30000.00,'2024-05-15','Chennai'),
(102,'Jill','Finance',32000.50,'2024-06-15','Chennai'),
(103,'Sam','Sales',25000.25,'2023-02-23','Salem'),
(104,'Prem','IT',45000.10,'2024-05-20','Coimbatore'),
(105,'Naveen','Sales',55000.00,'2025-06-15','Chennai'),
(106,'Janet','HR',70000.50,'2026-05-26','Chennai'),
(107,'Sona','HR',52000.25,'2026-05-02','Kancheepuram'),
(108,'Kuhu','IT',65000.00,'2021-05-10','Coimbatore'),
(109,'Pihu','Finance',45000.00,'2020-07-15','Trichy'),
(110,'Priya','Finance',57000.50,'2019-05-17','Trichy');

select upper(emp_name) as result from employees;
select year(joining_date) as result from employees;
select * from employees where joining_date>='2024-01-01';
select dept, sum(salary) as Total_Salary from employees group by dept;
select dept, avg(salary) as Average_Salary from employees group by dept having avg(salary)>40000;
select dept, sum(salary) as Salary from employees group by dept order by Salary desc limit 1;


# Task 2 - E-commerce Sales Analysis

use task;
create table orders(order_id int auto_increment primary key, customer_name varchar(50) not null, product_name varchar(50), 
category varchar(30), quantity int, price decimal(10,2), order_date date);
Insert into orders (customer_name, product_name, category, quantity, price, order_date) Values
('Jack', 'Laptop', 'Electronics', 2, 45000.00, '2025-01-15'),
('Jill', 'Mouse', 'Accessories', 3, 500.00, '2025-01-20'),
('Sam', 'Keyboard', 'Accessories', 2, 1500.00, '2025-02-10'),
('Prem', 'Mobile', 'Electronics', 1, 25000.00, '2025-02-15'),
('Naveen', 'Office Chair', 'Furniture', 2, 5000.00, '2025-03-05'),
('Janet', 'Headphones', 'Electronics', 3, 2000.00, '2025-03-12'),
('Sona', 'Table', 'Furniture', 1, 8000.00, '2025-01-18'),
('Kuhu', 'Printer', 'Electronics', 2, 12000.00, '2025-02-25'),
('Pihu', 'Monitor', 'Electronics', 1, 15000.00, '2025-03-10'),
('Priya', 'USB Cable', 'Accessories', 5, 300.00, '2025-04-20');

select * from orders;
select lower(customer_name) as result from orders;
select left(product_name,3) as result from orders;
select *,quantity*price as Total_Amount from orders;
select category, sum(quantity*price) as Sales from orders group by category;
select category, sum(quantity*price) as Sales from orders group by category having sum(quantity*price)>50000;
select month(order_date) as Month, count(order_id) as Number_of_Orders from orders group by month(order_date);
select * from orders order by price desc limit 1;

# Task 3 - Hospital Patient Management System

use task;
create table patients (patient_id int primary key, patient_name varchar(50) not null,gender varchar(10)check(gender in('male','female')),
 disease varchar(50), doctor_name varchar(50),  treatment_cost decimal(10,2), admission_date date);
insert into patients values(101, 'Jack', 'male', 'Fever', 'Dr. Kumar', 5000.00, '2025-01-15'),
(102, 'Jill', 'Female', 'Diabetes', 'Dr. Priya', 12000.00, '2025-02-20'),
(103, 'Sam', 'Male', 'Heart Disease', 'Dr. Kumar', 55000.00, '2025-03-10'),
(104, 'Prem', 'Male', 'Fever', 'Dr. Anand', 4500.00, '2025-04-05'),
(105, 'Naveen', 'Male', 'Asthma', 'Dr. Priya', 15000.00, '2025-05-12'),
(106, 'Janet', 'Female', 'Diabetes', 'Dr. Anand', 18000.00, '2025-06-18'),
(107, 'Sona', 'Female', 'Heart Disease', 'Dr. Kumar', 65000.00, '2026-01-25'),
(108, 'Kuhu', 'Female', 'Asthma', 'Dr. Priya', 10000.00, '2026-02-14'),
(109, 'Pihu', 'Female', 'Fever', 'Dr. Anand', 3500.00, '2026-03-20'),
(110, 'Priya', 'Female', 'Diabetes', 'Dr. Kumar', 20000.00, '2024-07-15');

select upper(patient_name) as result from patients;
select month(admission_date)as M,year(admission_date) as Y from patients;
select * from patients where admission_date between '2025-01-01' and '2025-12-31';
select disease, sum(treatment_cost) as Total_Cost from patients group by disease;
select doctor_name, avg(treatment_cost) as Average_Cost from patients group by doctor_name;
select doctor_name, count(patient_name) as Number_of_patients from patients group by doctor_name having count(patient_name)>2;
select max(treatment_cost) as Maximum_Cost, min(treatment_cost) as Minimum_Cost from patients;


# Task 4 - Movie Ticket Booking System

use task;
create table movie_bookings (booking_id int auto_increment primary key, customer_name varchar(50) not null, movie_name varchar(50),
theatre_name varchar(50), tickets int check(tickets>=1), ticket_price decimal(10,2), booking_date date);
insert into movie_bookings (customer_name,movie_name,theatre_name,tickets,ticket_price,booking_date) values
('Chitra','Kutti','PKS',14,2920,'2026-12-07'),
('Arjun','Muni','PVR',9,1920,'2026-12-24'),
('Madhu','Minsara Kanna','PKS',10,2600,'2026-12-01'),
('Gopi','Muni','PVR',15,3000,'2026-12-07'),
('Raghu','Madura','PKS',2,420,'2026-12-26'),
('Bharu','Kutti','AVM',13,2420,'2026-12-31');

select upper(movie_name) as result from movie_bookings;
select year(booking_date) as result from movie_bookings;
select movie_name, sum(tickets*ticket_price) as Total_Revenue from movie_bookings group by movie_name;
select theatre_name, sum(tickets) as Total_tickets from movie_bookings group by theatre_name;
select movie_name, sum(tickets) as Total_tickets from movie_bookings group by movie_name having sum(tickets)>20;
select theatre_name, sum(tickets*ticket_price) from movie_bookings group by theatre_name order by sum(tickets*ticket_price) desc limit 1;
select *from movie_bookings where customer_name like '%a%';


#  Task 5 - Banking Transaction Analysis

use task;
create table transactions (transaction_id int primary key, customer_name varchar(50) not null, 
account_type varchar(30)check(account_type in('savings','current')), transaction_type varchar(20), amount decimal(10,2), 
transaction_date date, branch varchar(30));
insert into transactions values(101,'Murali','savings','Deposit',650000,'2026-11-07','Adambakkam'),
(102,'Manju','current','Withdrawal',10000,'2026-11-29','Adambakkam'),
(103,'Nithish','current','Transfer',150000,'2026-12-05','Alandur'),
(104,'Yashika','savings','Withdrawal',45000,'2025-11-07','Adambakkam'),
(105,'Gopal','savings','NEFT',375000,'2025-10-04','Guindy'),
(106,'Ravi','savings','Deposit',83000,'2026-05-17','Guindy');

select upper(customer_name) as result from transactions;
select year(transaction_date) as Y,month(transaction_date) as M from transactions;
select * from transactions where amount>10000;
select branch, sum(amount) as Total_Transactions from transactions group by branch;
select branch, avg(amount) as Average_Transactions from transactions group by branch having avg(amount)>15000;
select transaction_type, count(amount) as No_of_transactions from transactions group by transaction_type
having transaction_type in('deposit','withdrawal');
select branch, sum(amount) as Total_Transactions from transactions group by branch order by Total_Transactions desc limit 1;
select * from transactions where customer_name like'%n';
