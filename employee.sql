create table employee(id int primary key,name varchar(30) not null,salary int check(salary>35000),branch varchar(30) check(branch in ('ECE','EEE','CSE','MECH')),city varchar(30) default 'hyderabad',phoneno bigint unique);
select*from employee;
insert into employee values(1,'kee',36000,'ece','chennai',9014257939);
select*from employee;
insert into employee(id,name,salary,branch,phoneno) values(2,'ram',40000,'eee',7672085200);
select*from employee;

create table employees(id int primary key auto_increment,name varchar(30) not null,age int);
insert into employees(name,age) values('uma',20);
select*from employees;
/*window ranking functions*/
/*give the unique rank for each column in employee*/
select first_name,last_name,row_number() over() as unique_rank from employees;
select first_name,last_name,salary,row_number() over(order by salary desc) as unique_rank from employees;
select first_name,last_name,salary,row_number() over(order by salary desc) as unique_rank from employees;
select first_name,last_name,salary,rank() over(order by salary desc) as unique_rank from employees;
select first_name,last_name,salary,dense_rank() over(order by salary desc) as unique_rank from employees;
/*use dense_rank display 10th rank employee table based on salary desc order*/

select first_name,last_name from(select *,dense_rank() over(order by salary desc) as unique_rank from employees)as emp where unique_rank=10 ; 

/*use dense rank divide the groups based on the department.display the data salary,joining date*/
select salary,hire_date,dense_rank() over(PARTITION BY department_id order by salary asc) as rnk from employees;
/*assign a row number to evary employee order by salary highest first*/
select *,row_number() over(order by salary desc) as rnk from employees;
/*assign a row number to employees within each department order by salary highest first*/
select *,row_number() over(group by department order by salary desc)
