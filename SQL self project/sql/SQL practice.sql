Create database hr_employees_analysis;

use hr_employees_analysis;

show databases;

Create table Departments(
 department_id int primary key auto_increment,
 department_name varchar(100) not null,
 location varchar(100)
 );
 
 create table Job_titles(
  job_id int primary key auto_increment,
  job_title varchar(100) not null
  );

create table employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(20),
    hire_date date not null,
    termination_date DATE,
    employment_status VARCHAR(20),
    department_id INT,
    job_id INT,
    
    foreign key(department_id) references Departments(department_id),
    foreign key(job_id) references Job_titles(job_id)
    );
    
   create table salary_history (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,

    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
); 

create table performance_reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    review_date DATE NOT NULL,
    rating DECIMAL(3,2),
    comments VARCHAR(255),

    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

show tables;


INSERT INTO Departments
(department_id, department_name, location)
VALUES
(1, 'Human Resources', 'Dhaka'),
(2, 'Information Technology', 'Dhaka'),
(3, 'Finance', 'Chattogram'),
(4, 'Marketing', 'Dhaka'),
(5, 'Sales', 'Sylhet'),
(6, 'Operations', 'Dhaka'),
(7, 'Customer Support', 'Rajshahi'),
(8, 'Research and Development', 'Chattogram');

SELECT * FROM Departments;


INSERT INTO Job_titles
(job_id, job_title)
VALUES
(1, 'HR Manager'),
(2, 'HR Executive'),
(3, 'Software Engineer'),
(4, 'Data Analyst'),
(5, 'IT Support Specialist'),
(6, 'Accountant'),
(7, 'Finance Manager'),
(8, 'Marketing Executive'),
(9, 'SEO Specialist'),
(10, 'Sales Manager'),
(11, 'Sales Executive'),
(12, 'Operations Manager'),
(13, 'Customer Support Executive'),
(14, 'Research Analyst'),
(15, 'Project Manager');

SELECT * FROM job_titles;


INSERT INTO employees
(employee_id, first_name, last_name, gender,
 hire_date, termination_date, employment_status,
 department_id, job_id)
VALUES
(1, 'Rahim', 'Ahmed', 'Male', '2019-03-15', NULL, 'Active', 1, 1),
(2, 'Nusrat', 'Jahan', 'Female', '2021-06-10', NULL, 'Active', 1, 2),
(3, 'Sakib', 'Hasan', 'Male', '2020-01-20', NULL, 'Active', 2, 3),
(4, 'Ayesha', 'Rahman', 'Female', '2022-04-12', NULL, 'Active', 2, 4),
(5, 'Tanvir', 'Hossain', 'Male', '2023-02-18', NULL, 'Active', 2, 5),
(6, 'Farzana', 'Akter', 'Female', '2018-08-05', NULL, 'Active', 3, 7),
(7, 'Imran', 'Khan', 'Male', '2021-11-22', NULL, 'Active', 3, 6),
(8, 'Maliha', 'Islam', 'Female', '2020-07-14', NULL, 'Active', 4, 8),
(9, 'Arif', 'Mahmud', 'Male', '2022-09-01', NULL, 'Active', 4, 9),
(10, 'Sumaiya', 'Chowdhury', 'Female', '2024-01-15', NULL, 'Active', 4, 8),
(11, 'Fahim', 'Ahmed', 'Male', '2019-05-20', NULL, 'Active', 5, 10),
(12, 'Sadia', 'Akter', 'Female', '2021-03-08', NULL, 'Active', 5, 11),
(13, 'Rakib', 'Hassan', 'Male', '2023-06-12', NULL, 'Active', 5, 11),
(14, 'Mehedi', 'Hasan', 'Male', '2018-12-10', NULL, 'Active', 6, 12),
(15, 'Tania', 'Sultana', 'Female', '2022-02-01', NULL, 'Active', 6, 12),
(16, 'Shakil', 'Ahmed', 'Male', '2020-10-18', NULL, 'Active', 7, 13),
(17, 'Mim', 'Akter', 'Female', '2023-08-25', NULL, 'Active', 7, 13),
(18, 'Nabil', 'Rahman', 'Male', '2021-01-11', NULL, 'Active', 8, 14),
(19, 'Jannat', 'Ara', 'Female', '2024-03-19', NULL, 'Active', 8, 14),
(20, 'Rafi', 'Islam', 'Male', '2019-09-23', NULL, 'Active', 2, 15),
(21, 'Sabbir', 'Hossain', 'Male', '2020-05-15', NULL, 'Active', 4, 8),
(22, 'Priya', 'Das', 'Female', '2022-07-10', NULL, 'Active', 3, 6),
(23, 'Anik', 'Roy', 'Male', '2023-01-05', NULL, 'Active', 5, 11),
(24, 'Sanjida', 'Islam', 'Female', '2017-04-20', NULL, 'Active', 1, 2),
(25, 'Rashed', 'Karim', 'Male', '2018-06-30', '2024-08-15', 'Terminated', 2, 3),
(26, 'Nabila', 'Sultana', 'Female', '2019-02-12', '2025-03-20', 'Terminated', 4, 9),
(27, 'Jahid', 'Hasan', 'Male', '2020-11-08', '2025-07-31', 'Terminated', 5, 11),
(28, 'Rumana', 'Akter', 'Female', '2021-05-16', '2026-02-28', 'Terminated', 7, 13),
(29, 'Shuvo', 'Rahman', 'Male', '2024-06-01', NULL, 'Active', 2, 3),
(30, 'Mariya', 'Haque', 'Female', '2025-01-10', NULL, 'Active', 4, 9);

-- Total employees
select count(*) from employees;


-- Display all employee information
select * from employees;


-- Find active employees
select * from employees
where employment_status='Active';


-- Find terminated employees
select * from employees
where employment_status='Terminated';


select * from employees
where termination_date is null;


INSERT INTO salary_history
(employee_id, salary, effective_from, effective_to)
VALUES
(1, 85000, '2019-03-15', NULL),
(2, 35000, '2021-06-10', NULL),
(3, 65000, '2020-01-20', NULL),
(4, 55000, '2022-04-12', NULL),
(5, 32000, '2023-02-18', NULL),
(6, 90000, '2018-08-05', NULL),
(7, 42000, '2021-11-22', NULL),
(8, 48000, '2020-07-14', NULL),
(9, 38000, '2022-09-01', NULL),
(10, 32000, '2024-01-15', NULL),
(11, 95000, '2019-05-20', NULL),
(12, 38000, '2021-03-08', NULL),
(13, 30000, '2023-06-12', NULL),
(14, 80000, '2018-12-10', NULL),
(15, 65000, '2022-02-01', NULL),
(16, 30000, '2020-10-18', NULL),
(17, 28000, '2023-08-25', NULL),
(18, 60000, '2021-01-11', NULL),
(19, 45000, '2024-03-19', NULL),
(20, 75000, '2019-09-23', NULL),
(21, 45000, '2020-05-15', NULL),
(22, 48000, '2022-07-10', NULL),
(23, 32000, '2023-01-05', NULL),
(24, 40000, '2017-04-20', NULL),
(25, 55000, '2018-06-30', '2024-08-15'),
(26, 35000, '2019-02-12', '2025-03-20'),
(27, 30000, '2020-11-08', '2025-07-31'),
(28, 28000, '2021-05-16', '2026-02-28'),
(29, 52000, '2024-06-01', NULL),
(30, 40000, '2025-01-10', NULL);

SELECT * FROM salary_history;

-- Find max salary
SELECT max(salary) FROM salary_history;

-- Find min salary
SELECT min(salary) FROM salary_history;

-- Find avg salary
SELECT avg(salary) FROM salary_history;



INSERT INTO performance_reviews
(employee_id, review_date, rating, comments)
VALUES
(1, '2026-01-15', 4.80, 'Excellent leadership'),
(2, '2026-02-10', 4.20, 'Strong HR coordination'),
(3, '2026-01-20', 4.50, 'Excellent technical skills'),
(4, '2026-02-15', 4.60, 'Strong analytical ability'),
(5, '2026-03-10', 3.50, 'Good technical support'),
(6, '2026-01-12', 4.90, 'Outstanding financial management'),
(7, '2026-02-18', 4.00, 'Reliable accounting work'),
(8, '2026-03-15', 4.30, 'Creative marketing ideas'),
(9, '2026-01-25', 3.80, 'Good SEO performance'),
(10, '2026-04-10', 4.10, 'Consistent performance'),
(11, '2026-02-20', 4.70, 'Excellent sales leadership'),
(12, '2026-03-05', 3.90, 'Good sales performance'),
(13, '2026-04-15', 3.50, 'Meets sales expectations'),
(14, '2026-01-18', 4.60, 'Strong operational leadership'),
(15, '2026-02-22', 4.20, 'Good operational planning'),
(16, '2026-03-20', 3.70, 'Good customer support'),
(17, '2026-04-12', 4.00, 'Effective customer communication'),
(18, '2026-02-25', 4.50, 'Strong research skills'),
(19, '2026-03-18', 4.30, 'Good research contribution'),
(20, '2026-01-30', 4.70, 'Excellent project management'),
(21, '2026-02-28', 3.80, 'Good marketing contribution'),
(22, '2026-03-22', 4.10, 'Reliable accounting work'),
(23, '2026-04-20', 3.60, 'Meets sales expectations'),
(24, '2026-01-10', 4.40, 'Strong HR experience'),
(25, '2024-06-15', 3.50, 'Satisfactory technical work'),
(26, '2024-12-10', 3.20, 'Needs improvement in SEO'),
(27, '2025-05-15', 3.00, 'Average sales performance'),
(28, '2025-12-15', 3.40, 'Satisfactory customer support'),
(29, '2026-05-10', 4.30, 'Good software development'),
(30, '2026-06-15', 4.10, 'Good SEO contribution');

SELECT * FROM performance_reviews;

-- count all history
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM job_titles;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM salary_history;
SELECT COUNT(*) FROM performance_reviews;


-- check whether the employee records correctly connect with departments and job titles.
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    j.job_title
from employees as e 
inner join Departments as d
on e.department_id = d.department_id
inner join Job_titles as j
on e.job_id = j.job_id;


-- Task-1:Retrieve all employee records
select * from employees;

-- Task-2:Display specific employee information
select 
	employee_id,
    first_name,
    last_name,
    hire_date,
    employment_status
from employees;

-- Task-3:Find all unique departments
select distinct department_id 
from employees;

-- Task-4:Find active employees
select count(*)
from employees
where employment_status = 'Active';

-- Task-5:Find terminated employees
select count(*)
from employees
where employment_status = 'Terminated';

-- Task-6:Find employees from the IT department
select * from employees 
where department_id = 2;

-- Task-7:Find employees hired after 2023
SELECT *
FROM employees
where hire_date > '2023-01-01';

-- Task-8:Find employees hired between 2020 and 2023
SELECT *
FROM employees
where hire_date between '2023-01-01' and  '2023-12-31';

-- Task-9:Find employees from selected departments
SELECT *
FROM employees
where department_id in (2,4,5);

-- Task-10:Find female employees
select count(*)
from employees
where gender = 'female';

-- Task-11:Sort employees by hiring date
select *
from employees
ORDER BY hire_date ASC;

-- Task-12:Find the 5 newest employees
select *
from employees
ORDER BY hire_date desc
limit 5;

-- Task-13:Retrieve all salary records
SELECT *
FROM salary_history;

-- Task-14:Find employees earning more than 50,000 BDT
SELECT *
FROM salary_history
where salary > 50000 ;

-- Task-15:Find the highest 5 salaries
select *
from salary_history
ORDER BY salary desc
limit 5;

-- Task 16-:Find salary records with no end date
SELECT *
FROM salary_history
where effective_to is null;

-- Task-17:Find employees whose last name starts with A
SELECT *
FROM employees
where last_name like 'A%';

-- Task-18:Find employees with a rating of 4 or above
SELECT *
FROM performance_reviews
where review_date > 4 ;

-- Task-19:Sort performance ratings
SELECT *
FROM performance_reviews
order by rating ASC;

-- Task-20:Find employees with ratings between 3 and 4
SELECT *
FROM performance_reviews
where rating between 3 and 4;

-- Task-21:Count total employees
SELECT COUNT(*)
FROM employees;

-- Task-22:Count active employees
SELECT COUNT(*)
FROM employees
where employment_status = 'active';

-- Task-23:Count terminated employees
SELECT COUNT(*)
FROM employees
where employment_status = 'Terminated';

-- Task-24:Find the average salary
SELECT AVG(salary)
FROM salary_history;

-- Task-25:Calculate total salary expenditure
SELECT SUM(salary)
FROM salary_history;

-- Task-26:Count employees by department ID
SELECT department_id, COUNT(*)
FROM employees
GROUP BY department_id;

-- Task-27:Count active employees by department
SELECT department_id, COUNT(*)
FROM employees
where employment_status = 'active'
group by department_id ;


-- Task-28:Count employees by gender
SELECT gender, COUNT(*)
FROM employees
group by gender;

-- Task-29:Count employees by employment status
SELECT employment_status, COUNT(*)
FROM employees
GROUP BY employment_status;

-- Task-30:Count employees by hiring year
SELECT YEAR(hire_date), COUNT(*)
FROM employees
group by YEAR(hire_date) ;

-- Task-31:Calculate average rating by employee
SELECT employee_id, AVG(rating)
FROM performance_reviews
GROUP BY employee_id;

-- Task-32:Count performance reviews by rating
SELECT rating, COUNT(*)
FROM performance_reviews
group by rating ;


-- Task-33:Find departments with more than 3 employees
SELECT department_id, COUNT(*)
FROM employees
group by department_id
having COUNT(*) > 3 ;

-- Task-34:Find hiring years with more than 2 employees
SELECT YEAR(hire_date), COUNT(*)
FROM employees
group by YEAR(hire_date)
having COUNT(*) > 2 ;

-- Task-35:Find rating groups with more than 3 reviews
SELECT rating, COUNT(*)
FROM performance_reviews
group by rating
having COUNT(*) > 2 ;

-- Task-36:Find employees with an average rating above 4
SELECT employee_id, AVG(rating)
FROM performance_reviews
group by employee_id
HAVING AVG(rating) > 4 ;

-- Task-37:Find employees with an average salary above 50,000 BDT
SELECT employee_id, AVG(salary)
FROM salary_history
group by employee_id
HAVING AVG(salary) > 50000;

-- Task-38:Display employee names with department names
SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees as e
INNER JOIN Departments  as d
ON e.department_id = d.department_id;

-- Task-39:Display employee names with job titles
SELECT
    e.first_name,
    e.last_name,
    j.job_title
FROM employees as e
INNER JOIN Job_titles as j
ON e.job_id = j.job_id;

-- Task-40:Display complete employee information
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    j.job_title
FROM employees as e
INNER JOIN Departments as d
    ON e.department_id = d.department_id
INNER JOIN Job_titles as j
    ON e.job_id = j.job_id;
    
-- Task-41:Display employee names with their salaries
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    s.salary
FROM employees as e
INNER JOIN salary_history as s
ON e.employee_id = s.employee_id;

-- Task-42:Find employees earning more than 50,000 BDT
SELECT
    e.first_name,
    e.last_name,
    s.salary
FROM employees as e
INNER JOIN salary_history as s
ON e.employee_id = s.employee_id
WHERE s.salary > 50000 ;

-- Task-43:Find the highest-paid employee
SELECT
    e.first_name,
    e.last_name,
    s.salary
FROM employees as e
INNER JOIN salary_history as s
ON e.employee_id = s.employee_id
ORDER BY s.salary DESC
LIMIT 1;

-- Task-44:Find department-wise average salaries
SELECT
    d.department_name,
    AVG(s.salary) AS average_salary
FROM employees as e
INNER JOIN Departments as d
    ON e.department_id = d.department_id
INNER JOIN salary_history as s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;

-- Task-45:Calculate department-wise salary expenditure
SELECT
    d.department_name,
    SUM(s.salary) AS total_salary
FROM employees as e
INNER JOIN Departments as d
    ON e.department_id = d.department_id
INNER JOIN salary_history as s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;

-- Task-46:Find all departments and their employees
SELECT
    d.department_name,
    e.first_name,
    e.last_name
FROM Departments as d
LEFT JOIN employees as e
ON d.department_id = e.department_id;

-- Task-47:Display all job titles and their employees
SELECT
    e.first_name,
    e.last_name,
    j.job_title
FROM employees as e
RIGHT JOIN Job_titles as j
ON e.job_id = j.job_id;

-- Task-48:Find average salary by job title
SELECT
    j.job_title,
    AVG(s.salary) AS average_salary
FROM employees as e
INNER JOIN Job_titles as j
    ON e.job_id = j.job_id
INNER JOIN salary_history as s
    ON e.employee_id = s.employee_id
GROUP BY j.job_title;

-- Task-49:Find the highest-paid employee in each department
SELECT
    d.department_name,
    MAX(s.salary) AS highest_salary
FROM Departments as  d
INNER JOIN employees as e
    ON d.department_id = e.department_id
INNER JOIN salary_history as s
    ON e.employee_id = s.employee_id
group by d.department_name ;

-- Task-50:Calculate active employee payroll by department
SELECT
    d.department_name,
    SUM(s.salary) AS monthly_payroll
FROM employees as e
INNER JOIN Departments as d
    ON e.department_id = d.department_id
INNER JOIN salary_history as s
    ON e.employee_id = s.employee_id
WHERE e.employment_status = 'Active'
AND s.effective_to IS NULL
group by d.department_name ;

-- Subquery Analysis & Advanced HR Business Questions
-- Task-51:Find employees earning above the company average salary
SELECT
    e.first_name,
    e.last_name,
    s.salary
FROM employees e
JOIN salary_history s
    ON e.employee_id = s.employee_id
WHERE s.salary > (
    SELECT AVG(salary)
    FROM salary_history
);


-- Task-52:Find employees earning above their department's average salary
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    s.salary
FROM employees as e
JOIN Departments as d
    ON e.department_id=d.department_id
JOIN salary_history as s
    ON e.employee_id=s.employee_id
WHERE s.salary > (

    SELECT AVG(s2.salary)
    FROM salary_history as s2
    JOIN employees as e2
        ON s2.employee_id=e2.employee_id
    WHERE e2.department_id = e.department_id

);

-- Data Quality Checks & Dataset Improvement
-- Check NULL values in employee records
SELECT *
FROM employees
WHERE first_name IS NULL
   OR last_name IS NULL
   OR gender IS NULL
   OR hire_date IS NULL
   OR employment_status IS NULL
   OR department_id IS NULL
   OR job_id IS NULL;
   
-- Check missing department and job information
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    j.job_title
FROM employees as e
LEFT JOIN Departments as d
    ON e.department_id = d.department_id
LEFT JOIN Job_titles as j
    ON e.job_id = j.job_id
WHERE d.department_id IS NULL
   OR j.job_id IS NULL;
   
-- Find duplicate records
SELECT
    employee_id,
    COUNT(*) AS total_records
FROM employees
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- Find invalid employment statuses
SELECT *
FROM employees
WHERE employment_status NOT IN ('Active', 'Terminated');

-- Find employees without salary records
SELECT
    e.employee_id,
    e.first_name,
    e.last_name
FROM employees as e
LEFT JOIN salary_history as s
    ON e.employee_id = s.employee_id
WHERE s.salary_id IS NULL;
