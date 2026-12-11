DROP TABLE EMPLOYEES;
CREATE TABLE departments (
    department_id    INT PRIMARY KEY,
    department_name  VARCHAR(50) NOT NULL UNIQUE,
    location         VARCHAR(50),
    budget           DECIMAL(12,2)
);
INSERT INTO departments (department_id, department_name, location, budget) VALUES
  (1, 'IT', 'Hyderabad', 9000000),
  (2, 'HR', 'Hyderabad', 3000000),
  (3, 'Finance', 'Mumbai', 5000000),
  (4, 'Marketing', 'Bengaluru', 6000000),
  (5, 'Sales', 'Delhi', 8000000),
  (6, 'Operations', 'Chennai', 4500000),
  (7, 'Legal', 'Mumbai', 2000000),
  (8, 'R&D', 'Bengaluru', 7000000),
  (9, 'Support', 'Chennai', 3500000),
  (10, 'Admin', 'Pune', 1500000);

CREATE TABLE employees (
    employee_id    INT PRIMARY KEY,
    first_name     VARCHAR(50)  NOT NULL,
    last_name      VARCHAR(50)  NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    department_id  INT,
    manager_id     INT,
    hire_date      DATE,
    job_title      VARCHAR(50),
    salary         DECIMAL(10,2),
    status         VARCHAR(10)  DEFAULT 'Active',
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id)    REFERENCES employees(employee_id)
);
INSERT INTO employees
  (employee_id, first_name, last_name, email, department_id,
   manager_id, hire_date, job_title, salary, status)
VALUES
  (101, 'Arjun', 'Mehta', 'arjun.mehta@company.com', 1, NULL, '2015-01-10', 'CEO', 250000, 'Active'),
  (102, 'Divya', 'Rao', 'divya.rao@company.com', 1, 101, '2016-03-15', 'IT Manager', 150000, 'Active'),
  (103, 'Karthik', 'Iyer', 'karthik.iyer@company.com', 1, 102, '2018-06-01', 'Software Engineer', 85000, 'Active'),
  (104, 'Sneha', 'Reddy', 'sneha.reddy@company.com', 1, 102, '2019-02-20', 'Software Engineer', 82000, 'Active'),
  (105, 'Rahul', 'Verma', 'rahul.verma@company.com', 2, 101, '2017-04-11', 'HR Manager', 120000, 'Active'),
  (106, 'Priya', 'Nair', 'priya.nair@company.com', 2, 105, '2020-01-05', 'HR Executive', 55000, 'Active'),
  (107, 'Amit', 'Sharma', 'amit.sharma@company.com', 3, 101, '2016-09-01', 'Finance Manager', 130000, 'Active'),
  (108, 'Neha', 'Gupta', 'neha.gupta@company.com', 3, 107, '2019-07-15', 'Accountant', 60000, 'Active'),
  (109, 'Vikram', 'Singh', 'vikram.singh@company.com', 4, 101, '2018-03-22', 'Marketing Manager', 125000, 'Active'),
  (110, 'Anjali', 'Patel', 'anjali.patel@company.com', 4, 109, '2021-01-10', 'Marketing Executive', 58000, 'Active'),
  (111, 'Suresh', 'Babu', 'suresh.babu@company.com', 5, 101, '2017-11-05', 'Sales Manager', 140000, 'Active'),
  (112, 'Meena', 'Kumari', 'meena.kumari@company.com', 5, 111, '2020-06-18', 'Sales Executive', 62000, 'Active'),
  (113, 'Rajesh', 'Kumar', 'rajesh.kumar@company.com', 5, 111, '2022-02-14', 'Sales Executive', 58000, 'Active'),
  (114, 'Pooja', 'Sharma', 'pooja.sharma@company.com', 6, 101, '2019-05-09', 'Operations Manager', 118000, 'Active'),
  (115, 'Manoj', 'Tiwari', 'manoj.tiwari@company.com', 6, 114, '2021-08-01', 'Operations Executive', 54000, 'Inactive'),
  (116, 'Kavya', 'Reddy', 'kavya.reddy@company.com', 8, 101, '2018-01-15', 'R&D Lead', 145000, 'Active'),
  (117, 'Farhan', 'Ali', 'farhan.ali@company.com', 8, 116, '2020-09-20', 'Research Engineer', 88000, 'Active'),
  (118, 'Swathi', 'Iyer', 'swathi.iyer@company.com', 9, 101, '2019-10-10', 'Support Manager', 95000, 'Active'),
  (119, 'Deepak', 'Rao', 'deepak.rao@company.com', 9, 118, '2022-05-01', 'Support Executive', 45000, 'Active'),
  (120, 'Ismail', 'Khan', 'ismail.khan@company.com', 1, 102, '2023-01-15', 'Junior Developer', 60000, 'Active'); 

 select*from employees where salary=(select max(salary) from employees);
 select max(salary) from employees;
  /* display the second highest salary with employee details*/
 select max(salary) from employees where salary<(select max(salary) from employees);
 select*from employees where salary=(select max(salary) from employees where salary<(select max(salary) from employees));
 /*find employees whose salary greater than the avg salary of all employees.show employee id first_name and salary.highest salary first*/
 select employee_id,first_name,salary from employees where salary>(select avg(salary) from employees);
 /*find employees whose salary greater than salary of karthik layer.show first_name,last_name and job_title.*/
 select salary from employees where first_name='karthik'and last_name='lyer';
 select first_name,last_name,salary from employees where salary>(select salary from employees where first_name='karthik' and last_name='lyer');
 /*find employees who  were hired after priya nair.show first_name,hire_date.sorted by hire_date*/
 select*from employees;
 select first_name,hire_date from employees where hire_date>(select hire_date from employees where first_name='priya' and last_name='nair') order by hire_date;
 /*Show first_name, salary and, next to every employee, the average salary of the whole company as company_avg (the same value on every row). Sort by salary, highest first.*/
 select first_name,salary,(select avg(salary) from employees) as company_avg  from employees order by salary desc;
 /*Find employees whose salary is less than the average salary of the HR department. Show first_name, salary and department_id.*/
 select first_name,salary,department_id from employees where salary<(select avg(salary) from employees where department_id =(select department_id from departments where department_name='hr'));
 /*First work out the average salary of every department, then find the highest of these averages. Show it as highest_dept_avg.*/
 select department_id,avg(salary) as salary from employees group by department_id;
 select max(salary) as highest_dept_avg from (select department_id,avg(salary) as salary from employees group by department_id)employees;
/*correlated queries
Find employees whose salary is greater than the average salary of their own department. Show first_name, department_id and salary, sorted by department_id and then salary (highest first).*/
select first_name,department_id,salary from employees as emp where salary>(select avg(salary) from employees where department_id=emp.department_id) order by department_id,salary;
/*Find the employees who earn the highest salary in their department. Show first_name, department_id and salary.*/
select first_name,department_id,salary from employees as e where salary=(select max(salary) from employees where department_id=e.department_id); 
/*Find employees who joined the company first in their department (earliest hire_date of the department). Show first_name, department_id and hire_date.*/
select first_name,department_id,hire_date from employees as e where hire_date=(select min(hire_date) from employees where department_id=e.department_id);
/*Find employees whose salary is more than half of their manager's salary. Show first_name, salary and manager_id.*/
select first_name,salary,manager_id from employees as e where salary> (select salary/2 from employees where employee_id=e.manager_id);
/*Find employees who manage at least 2 people. Show employee_id, first_name and job_title. */
select employee_id,first_name,job_title from employees as e where (select count(manager_id)>=2 from employees where manager_id=e.employee_id);

/*SUBQUERIES WITH ALL 
Find employees whose salary is greater than all salaries in the HR department. Show first_name and salary.*/
select first_name,salary from employees where salary>all(select salary from employees where job_title like 'hr%');
/*Find employees who were hired after all employees of the Sales department. Show first_name and hire_date.*/
select first_name,hire_date from employees where hire_date>all(select max(hire_date) from employees where job_title like 'sales%');
/*Find employees who work in a department located in Chennai. Show first_name and department_id.*/
select*from departments;
select first_name,department_id from employees where department_id=any(select department_id from departments where location='chennai');  
/*Find employees who work in the HR or Finance department. Show first_name and job_title.*/
select first_name,job_title from employees where department_id in(select department_id from departments where department_name in('hr','finance')); 