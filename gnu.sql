-- Active: 1791225070337@@127.0.0.1@3307@gnu
create database gnu;
use gnu;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30),
    joining_year INT
);
INSERT INTO employees
(emp_id, first_name, last_name, department, salary, city, joining_year)
VALUES
(101, 'Ram', 'Kumar', 'AI', 65000, 'Hyderabad', 2022),
(102, 'Ravi', 'Teja', 'HR', 42000, 'Warangal', 2021),
(103, 'Sita', 'Reddy', 'Finance', 95000, 'Bangalore', 2018),
(104, 'Pavan', 'Kumar', 'AI', 65000, 'Hyderabad', 2021),
(105, 'Anjali', 'Sharma', 'Marketing', 52000, 'Mumbai', 2020),
(106, 'Raj', 'Verma', 'EEE', 80000, 'Vijayawada', 2019),
(107, 'Sneha', 'Patel', 'Finance', 110000, 'Delhi', 2016),
(108, 'Arjun', 'Singh', 'AI', 120000, 'Pune', 2015),
(109, 'Kavya', 'Rao', 'HR', 50000, NULL, 2022),
(110, 'Rohit', 'Yadav', 'AI', 130000, 'Pune', 2014),
(111, 'Priya', 'Nair', 'Sales', 45000, 'Chennai', 2022),
(112, 'Vijay', 'Krishna', 'EEE', 80000, 'Vijayawada', 2018),
(113, 'Deepak', 'Reddy', 'HR', 47000, 'Warangal', 2021),
(114, 'Swetha', 'Rao', 'Finance', 88000, 'Hyderabad', 2019),
(115, 'Kiran', 'Patel', 'Marketing', 60000, 'Mumbai', 2020),
(116, 'Bhavya', 'Singh', 'Sales', 41000, 'Delhi', 2023),
(117, 'Madhu', 'Kumar', 'AI', 98000, 'Hyderabad', 2018),
(118, 'Harsha', 'Verma', 'EEE', 80000, 'Guntur', 2020),
(119, 'Divya', 'Sharma', 'HR', 53000, NULL, 2021),
(120, 'Sai', 'Teja', 'Finance', 75000, 'Bangalore', 2019),
(121, 'Meena', 'Patel', 'Sales', 39000, 'Chennai', 2023),
(122, 'Varma', 'Reddy', 'EEE', 80000, 'Warangal', 2019),
(123, 'Latha', 'Rao', 'Marketing', 55000, 'Delhi', 2020),
(124, 'Nikhil', 'Yadav', 'AI', 105000, 'Pune', 2017),
(125, 'Geetha', 'Nair', 'HR', 48000, 'Mumbai', 2022),
(126, 'Bharath', 'Krishna', 'Finance', 82000, 'Hyderabad', 2018),
(127, 'Anu', 'Sharma', 'Sales', 43000, 'Chennai', 2022),
(128, 'Teja', 'Patel', 'Marketing', 62000, 'Bangalore', 2020),
(129, 'Rakesh', 'Singh', 'AI', 115000, 'Hyderabad', 2016),
(130, 'Manoj', 'Verma', 'EEE', 80000, 'Vijayawada', 2018);
select*from employees;
/*assign a row number to employees within each department order by salary highest first*/
select *,row_number() over(partition by department order by salary desc) as rnk from employees;
/*show exactly one highest paid employee per department(break ties by smaller emp_id).*/
select * from(select *,row_number() over(PARTITION BY department order by salary desc) as rnk from employees)emp where rnk =1;
/*list top 2 earners in each department.*/
select * from (select *,row_number() over(PARTITION BY department order by salary desc) as rnk from employees)emp where rnk<=2;
/*find the employee in the fifth position of salary highest first,ties broken by emp_id*/
select * from (select *,row_number() over(order by salary desc,emp_id) as rnk from employees)emp where rnk=5;
/*show page 2 of the employees list(rows 11-20) ordered by emp_id using row_number instead of limit.*/
select * from (select *,row_number() over(order by emp_id) as rnk from employees)emp where rnk between 11 and 20;
/*find the most recently joined employee in each city skip the rows where city is null*/
select * from(select *,row_number() over(PARTITION BY city Order by joining_year desc) as rnk from employees where city is not null)emp where rnk=1;
/*rank function*/
/*show all top-paid employees in each department including ties.*/
select *from(select *,rank() over(PARTITION BY department order by salary desc) as rnk from employees)emp where rnk=1;
/*find the 3rd highest salary in each department with the employees who earn*/
select *from(select*,dense_rank() over(PARTITION BY department order by salary desc)as rnk from employees)emp where rnk=3;
select *from(select*,dense_rank() over(PARTITION BY city order by salary desc)as rnk from employees)emp where rnk=3;

/*lead():display the next row*/
/*show each employee salary with the next salary where order by salary,lowest first*/
select *,lead(salary) over(order by salary) as next from employees;
select *,lead(salary) over(PARTITION BY department order by salary) as next from employees;
/*lag():display previous row*/
select *,lag(salary) over(PARTITION BY department order by salary) as previous from employees;
/*first_value()*/
/*show the company highest salary next to every employee*/
select *,first_value(salary) over(ORDER BY salary desc) as next from employees;
/*last_value()*/
select*,LAST_VALUE(salary) over(order by salary desc rows between UNBOUNDED PRECEDING and UNBOUNDED FOLLOWING) as next from employees;
/*show the lowest earners name in each department using last_value with salary ordered high to low.*/
select first_name,last_name,LAST_VALUE(first_name) over(PARTITION BY department ORDER BY salary desc rows between UNBOUNDED preceding and UNBOUNDED FOLLOWING) as next from employees;
#MAX function:;

/*show each emp with max salary in their department using aggregate function*/
SELECT *,MAX(salary) OVER (partition by department ORDER BY salary DESC) AS highest FROM employees;

/*show each emp with MIN salary in their department using aggregate function*/
SELECT *,MIN(salary) OVER (partition by department ORDER BY salary DESC rows between unbounded preceding and unbounded following) AS highest FROM employees;

/*show each emp with AVG salary in their department using aggregate function*/
SELECT *,AVG(salary) OVER (partition by department ORDER BY salary DESC rows between unbounded preceding and unbounded following) AS highest FROM employees;

/*show each emp with sum salary in their department using aggregate function*/
SELECT *,SUM(salary) OVER (partition by department ORDER BY salary DESC rows between unbounded preceding and unbounded following) AS highest FROM employees;

/*show  NO. OF emp with salary in their department using aggregate function*/
SELECT *,COUNT(salary) OVER (ORDER BY salary DESC rows between unbounded preceding and unbounded following) AS highest FROM employees;

/*ntile(n):dividing the groups based on n value*/
select*,n tile(3) over(partition by department) as next from employees;
/*views:created by select statements using as keyword
1.updated views:original table updates
2.non updatable views:original table doesnot change if we use group by,join,aggregate functions while creating virtual table
if we update original table then virtual table updated */
create view ai_dept as select * from employees where department='ai';
select*from ai_dept;









