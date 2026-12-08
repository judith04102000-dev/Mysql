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

select current_date();

select curdate() as today;

select now() as current_datetime;

select current_timestamp();

select year(joining_date) as result from emp;    #year
select year('2019-04-27') as result;

select month(joining_date) as result from emp;   #month
select month('2019-04-27') as result;

select day(joining_date) as result from emp;      #day
select day('2019-04-27') as result;

select monthname(joining_date) as result from emp;      #monthname
select monthname('2019-04-27') as result;

select dayname(joining_date) as result from emp;      #dayname
select dayname('2019-04-27') as result;

select dayofweek(joining_date) as result from emp;      #dayofweek
select dayofweek('2019-04-27') as result;

select dayofyear(joining_date) as result from emp;      #dayofweek
select dayofyear('2019-04-27') as result;

select week('2026-11-04') as result;    #week

select weekday('2026-11-04') as result;    #weekday

select date('2026-11-04 13:30:45') as result;    #date

select time('2026-11-04 13:30:45') as result;    #time

select datediff('2026-11-05','2026-11-01') as result;  #datediff

select timediff('18:00:00','09:00:00') as result;      #timediff
select timediff('1:00:00','09:00:00') as result;

select date_add('2026-11-04', Interval 10 day) as result;    #date_add

select date_add('2026-11-04', Interval 2 month) as result;

select date_add('2026-11-04', Interval 1 year) as result;

select date_sub('2026-11-04', Interval 10 day) as result;   #date_sub

select adddate('2026-11-04',5) as result;    #adddate

select subdate('2026-11-04',5) as result;    #subdate

select last_day('2026-11-04') as result;    #lastday

select str_to_date('04-11-2026','%d-%m-%Y') as result;  #str_to_date

select date_format('2026-11-04','%d-%m-%Y') as result;   #date_format
select date_format('2026-11-04','%m-%Y') as result;
select date_format('2026-11-04','%M-%Y') as result;
select date_format('2026-11-04','%m-%y') as result;

select extract(year from '2026-11-04')as result;     #extract
select extract(month from '2026-11-04')as result;   
select extract(day from '2026-11-04')as result;   
select extract(quarter from '2026-11-04')as result;

select makedate(2026,100) as result;   #makedate   

#Important format specifiers

select date_format('2026-10-04','%W') as result;
select date_format('2026-10-04','%Y') as result;
select date_format('2026-10-04','%y') as result;
select date_format('2026-10-04','%m') as result;
select date_format('2026-10-04','%M') as result;
select date_format('2026-10-04','%b') as result;
select date_format('2026-10-04','%d') as result;
select date_format('2026-10-04','%D') as result;
select date_format('2026-10-04','%a') as result;
select time_format('19:23:05','%H') as result;
select time_format('19:23:05','%h') as result;
select time_format('19:23:05','%i') as result;
select time_format('19:23:05','%s') as result;
select time_format('07:23:05','%p') as result;


