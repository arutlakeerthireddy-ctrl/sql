-- Active: 1791225070337@@127.0.0.1@3307@hcl
use hcl;
CREATE TABLE employees1 (
    emp_id int ,
    emp_name VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    age INT,
    city VARCHAR(50),
    department VARCHAR(50)
);
INSERT INTO employees1 VALUES
(101, ' Ram Kumar ', 'RAM@GMAIL.COM', 45678.567, 25, 'Hyderabad', 'IT'),
(102, 'RAVI', 'ravi@gmail.com', 32500.456, 28, 'Warangal', 'HR'),
(103, 'Sita Devi', NULL, 55000.789, 24, NULL, 'IT'),
(104, 'Kiran', 'kiran@gmail.com', -25000.50, 30, 'Hyderabad', 'Sales'),
(105, 'Priya Sharma', 'PRIYA@GMAIL.COM', 60000.999, 26, 'Karimnagar', 'HR'),
(106, 'Arjun', NULL, 40000.50, NULL, 'Warangal', 'IT');
select*from employees1;
create table staging_layer select*from employees1;
select*from staging_layer;
update staging_layer set emp_name=trim(emp_name) ;
select*from staging_layer;
update staging_layer set email=lower(email);
select*from staging_layer;
update staging_layer set department=upper(department);
select*from staging_layer;
update staging_layer set age=coalesce(age,0);
select*from staging_layer;
update staging_layer set email=coalesce(email,'unknown');
select*from staging_layer;
update staging_layer set city=coalesce(city,'unknown');
select*from staging_layer;
update staging_layer set salary=abs(salary);
select*from staging_layer;
update staging_layer set salary=round(salary,0);
select*from staging_layer;
select emp_name,email,salary,age,city,department,count(*) as total from  staging_layer group by emp_name,email,salary,age,city,department having total>1;
insert into staging_layer values(109,'rk','unknown',83456.00,34,'hyderabad','CSE'),(109,'rk','unknown',83456.00,34,'hyderabad','CSE'),(109,'rk','unknown',83456.00,34,'hyderabad','CSE');
select*from staging_layer;
DELETE FROM staging_layer
WHERE emp_id = 109
LIMIT 2;
select*from staging_layer;
update staging_layer set city=REPLACE(city,'hyderabad','Hyderabad');
select*from staging_layer;
create table data_warehouse select*from staging_layer;
select*from data_warehouse;
  
