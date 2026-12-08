#  Question 1

use CompanyDB;
create table employees1 (emp_id int primary key, emp_name varchar(50) not null, age int, dept varchar(20), salary int, email varchar(30) not null);
insert into employees1 values(101,'Jack',21,'IT',30000,'jack123@gmail.com'),
(102,'Jill',31,'Finance',32000,'jill123@gmail.com'),
(103,'Sam',25,'IT',25000,'sam123@gmail.com'),
(104,'Prem',42,'Marketing',45000,'prem123@gmail.com'),
(105,'Naveen',38,'Technical',55000,'naveen123@gmail.com');
select *from employees1;
select *from employees1 where salary>30000;

#  Question 2

use college;
create table students(std_id int primary key, std_name varchar(50), age int, course varchar(30), marks int check (marks between 0 and 100), city varchar(30));
insert into students values (101,'Anju',21,'BCA',75,'Chennai'),
(102,'Jill',31,'BCA',84,'Coimbatore'),
(103,'Sam',25,'BCOM',80,'Salem'),
(104,'Anadhi',42,'BSC',55,'Salem'),
(105,'Naveen',38,'BCOM',92,'Chennai');
select * from students where marks >80;
select * from students where city='chennai';
select * from students where std_name like 'a%' ;

#  Question 3

use judy;
create table products1(product_id int primary key, product_name varchar(50), category varchar(30),price int check(price>0), stock int default 10);
insert into products1 (product_id,product_name,category,price) values(121,'Laptop','Electronics',25000),
(122,'Mouse','Accessories',1500),
(123,'Keyboard','Accessories',4000),
(124,'Office Chair','Furniture',3500),
(125,'Telephone','Electronics',15000);
select * from products1;
select * from products1 where price between 500 and 2000;
select * from products1 where category= 'Electronics' or category= 'furniture';
insert into products1 values (126,'Table','Furniture',6000,2);
select * from products1 where stock<5;
update products1 set price=2000 where product_id=123;
delete from products1 where product_id=126;
