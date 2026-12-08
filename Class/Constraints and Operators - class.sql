use TrainingDB;
create table reg (reg_id int auto_increment primary key, std_name varchar(50) not null, age int check (age>=20), city varchar(20) default 'chennai', ph_no bigint unique);
insert into reg (std_name,age,ph_no) values ('j',22,null), ('k',25,14569875),('l',34,null);
select * from reg;

create table course (reg_id int primary key, c_name varchar(50), foreign key (reg_id) references reg(reg_id));
insert into course values (1,'java'),(2,'dbms'),(3,'gen');
select *from course;

create table reg1 (id int auto_increment primary key, std_name varchar(50) not null, dept varchar(30),age int check (age>=20), city varchar(20) , ph_no bigint);
insert into reg1 (std_name,dept,age,city,ph_no) values('Kevin','Java',24,null,984041968),('Stephen','Genai',32,'Kerala',null),
('Kevin','C',22,'Chennai',91452698),
('Janet','DDL',28,'Salem',null),
('Sam','Java',27,null,984041968);
select*from reg1;
drop table reg1;
select*from reg1 where dept='Java';
select*from reg1 where age>=27;
select*from reg1 where dept='Java' and age>=26; #and
select*from reg1 where city='chennai' or dept='c';  #or
select*from reg1 where not dept='java';  #not
select*from reg1 where age between 20 and 27;  #between
select*from reg1 where dept in ('Genai','C');  #in
select*from reg1 where dept = ('Genai','C');
select*from reg1 where dept not in ('Gen','c');     #notin

select *from reg1 where std_name like 'S%';
select*from reg1 where std_name like '%m';
select*from reg1 where std_name like '__e%';

select*from reg1 where ph_no is null;
select*from reg1 where ph_no is not null;

select std_name,dept from reg1;

select std_name as s_name from reg1;
select dept dp from reg1;

select distinct std_name,dept from reg1;
select distinct dept from reg1;
select distinct std_name from reg1;

use college1;
describe products;
select * from products;
