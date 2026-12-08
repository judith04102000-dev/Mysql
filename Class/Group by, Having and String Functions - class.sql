use CompanyDB;
create table employees1 (emp_id int primary key, emp_name varchar(50) not null, age int, dept varchar(20), salary int, email varchar(30) not null);
insert into employees1 values(101,'Jack',21,'IT',30000,'jack123@gmail.com'),
(102,'Jill',31,'Finance',32000,'jill123@gmail.com'),
(103,'Sam',25,'IT',25000,'sam123@gmail.com'),
(104,'Prem',42,'Marketing',45000,'prem123@gmail.com'),
(105,'Naveen',38,'Technical',55000,'naveen123@gmail.com');
select *from employees1;

select dept, sum(salary) from employees1 group by dept;  #GROUP BY

select dept, avg(salary) from employees1 group by dept having avg(salary)>=32000;  #HAVING

select upper('judy') as results;                      #UPPER
select upper(emp_name) as result from employees1;

select lower(emp_name) as result from employees1;      #LOWER

select length(emp_name) as result from employees1;        #LENGTH (IT WILL COUNT THE SPACE TOO)
select length('judith metilda') as result from employees1; 

select concat('Judith' ' ' 'Stephen') as result;          #CONCAT
select concat(emp_name,'  ', email) as result from employees1;

select substring('angelina',3,5) as result;              #SUBSTRING
select substring(emp_name,2,4) as result from employees1;

select left('himalyya',5) as result;           #LEFT
select right('himalyya',5) as result;          #RIGHT

select trim(emp_name) as result from employees1;         #TRIM
select trim('    dgu hkgdzuc aucgu     ') as result;

select ltrim('        udy  ') as result;       #lEFT TRIM
select rtrim('        udy  ') as result;       #RIGHT TRIM

select replace('i  like icecream','like','love') as result;       #REPLACE (CASE SENSITIVE)
select replace(emp_name,'j','k') from employees1;

select reverse ('judith') as result;               #REVERSE
select reverse (emp_name) as result from employees1;

select repeat('sql ', 3) as result;                  #REPEAT
select repeat(emp_name,2) as result from employees1;


/* Replace Vs Insert
- Replace() replaces matching text inside a string
- Insert() Inserts new characters into a string at a specified position */

select insert('Database',5,3,'mysql') as result;                 #INSERT
select insert(emp_name,2,0,'python') as result from employees1;

select locate('sql','mysql database') as result;                 #LOCATE
select locate('a',emp_name) as result from employees1;

select lpad('123',8,'0') as result;                 #LPAD

select rpad('sql',6,'*') as result;                 #RPAD

select concat('Database',space(5),'mysql') as result;                 #SPACE

select format(1234567.567,2) as result;                 #FORMAT





















