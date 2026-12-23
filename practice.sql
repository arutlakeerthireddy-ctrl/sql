-- Active: 1791225070337@@127.0.0.1@3307@practice
create database practice;
use practice;
CREATE TABLE employees(
    emp_id INT,
    emp_name VARCHAR(30),
    salary INT,
    department VARCHAR(30),
    manager_id INT
);
INSERT INTO employees VALUES
(1, 'Raj', 60000, 'IT', 3),
(2, 'Kiran', 45000, 'IT', 3),
(3, 'Anil', 90000, 'IT', NULL),
(4, 'Priya', 50000, 'HR', 6),
(5, 'Ravi', 40000, 'HR', 6),
(6, 'Suresh', 80000, 'HR', NULL),
(7, 'Arjun', 55000, 'Sales', 3),
(8, 'Divya', 35000, 'Sales', 7);
/*self join:*/
/*find employee names and manager names*/
select e.emp_name,m.emp_name as manager_name from employees e join employees m on e.manager_id=m.emp_id;


