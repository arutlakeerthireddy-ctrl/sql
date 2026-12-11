create table employee(id int primary key,name varchar(30) not null,salary int check(salary>35000),branch varchar(30) check(branch in ('ECE','EEE','CSE','MECH')),city varchar(30) default 'hyderabad',phoneno bigint unique);
select*from employee;
insert into employee values(1,'kee',36000,'ece','chennai',9014257939);
select*from employee;
insert into employee(id,name,salary,branch,phoneno) values(2,'ram',40000,'eee',7672085200);
select*from employee;

create table employees(id int primary key auto_increment,name varchar(30) not null,age int);
insert into employees(name,age) values('uma',20);
select*from employees;
