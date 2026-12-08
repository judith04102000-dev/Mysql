use TrainingDB;
create table reg (reg_id int auto_increment primary key, std_name varchar(50) not null, age int check (age>=20), city varchar(20) default 'chennai', ph_no bigint unique);
insert into reg (std_name,age,ph_no) values ('j',22,null), ('k',25,14569875),('l',34,null);
select * from reg;

create table course (reg_id int primary key, c_name varchar(50), foreign key (reg_id) references reg(reg_id));
insert into course values (1,'java'),(2,'dbms'),(3,'gen');
select *from course;
