create database employees1;
CREATE TABLE employees (emp_no      INT NOT NULL,birth_date  DATE NOT NULL,first_name  VARCHAR(14) NOT NULL,last_name   VARCHAR(16) NOT NULL,
	gender ENUM ('M','F') NOT NULL,    
    hire_date   DATE NOT NULL,
    PRIMARY KEY (emp_no) 
);
INSERT INTO employees 
(emp_no, birth_date, first_name, last_name, gender, hire_date)
VALUES
(101, '1998-05-12', 'Rohan', 'Kumar', 'M', '2023-01-10'),
(102, '1997-03-22', 'Amit', 'Sharma', 'M', '2022-06-15'),
(103, '1999-08-18', 'Neha', 'Verma', 'F', '2023-03-12'),
(104, '1996-11-05', 'Priya', 'Singh', 'F', '2021-09-20'),
(105, '1995-02-14', 'Rahul', 'Mehta', 'M', '2020-12-01'),
(106, '1998-07-30', 'Anjali', 'Gupta', 'F', '2022-02-18'),
(107, '1997-01-09', 'Vikas', 'Yadav', 'M', '2021-05-10'),
(108, '1999-10-25', 'Sneha', 'Patel', 'F', '2023-07-01'),
(109, '1996-06-17', 'Arjun', 'Malhotra', 'M', '2020-03-14'), 
(110, '1995-09-02', 'Kavita', 'Joshi', 'F', '2019-11-11'), 
(111, '1998-12-19', 'Suresh', 'Rao', 'M', '2021-08-22'),
(112, '1997-04-11', 'Pooja', 'Iyer', 'F', '2022-04-05'),
(113, '1996-01-28', 'Manish', 'Bansal', 'M', '2020-10-30'),
(114, '1999-09-09', 'Ritika', 'Chopra', 'F', '2023-02-19'),
(115, '1995-07-07', 'Deepak', 'Agarwal', 'M', '2019-06-25'),
(116, '1998-03-16', 'Nidhi', 'Saxena', 'F', '2022-01-14'),
(117, '1996-05-21', 'Kunal', 'Kapoor', 'M', '2020-08-08'),
(118, '1997-11-13', 'Swati', 'Mishra', 'F', '2021-12-02'),
(119, '1999-02-03', 'Akash', 'Pandey', 'M', '2023-05-27'),
(120, '1995-10-29', 'Meenal', 'Arora', 'F', '2019-04-18'),
(121, '1998-06-06', 'Naveen', 'Thakur', 'M', '2022-09-09'),
(122, '1997-08-15', 'Isha', 'Khanna', 'F', '2021-03-16'),
(123, '1996-12-01', 'Rakesh', 'Soni', 'M', '2020-01-05'),
(124, '1999-01-20', 'Divya', 'Goyal', 'F', '2023-06-11'),
(125, '1995-04-27', 'Mohit', 'Jain', 'M', '2019-07-23'),
(126, '1998-09-14', 'Aarti', 'Kulkarni', 'F', '2022-11-30'),
(127, '1996-02-10', 'Sanjay', 'Deshmukh', 'M', '2020-05-19'),
(128, '1997-06-24', 'Riya', 'Nair', 'F', '2021-10-07'),
(129, '1999-11-08', 'Harsh', 'Tripathi', 'M', '2023-08-03'),
(130, '1995-01-31', 'Payal', 'Mathur', 'F', '2019-02-12');

CREATE TABLE salaries (emp_no INT NOT NULL,salary INT NOT NULL,from_date DATE NOT NULL,to_date DATE NOT NULL,
FOREIGN KEY (emp_no) REFERENCES employees (emp_no) ON DELETE CASCADE,PRIMARY KEY (emp_no, from_date));

INSERT INTO salaries (emp_no, salary, from_date, to_date)
VALUES
(101, 45000, '2023-01-10', '2024-01-09'),
(102, 48000, '2022-06-15', '2023-06-14'),
(103, 52000, '2023-03-12', '2024-03-11'),
(104, 50000, '2021-09-20', '2022-09-19'),
(105, 60000, '2020-12-01', '2021-11-30'),
(106, 47000, '2022-02-18', '2023-02-17'),
(107, 53000, '2021-05-10', '2022-05-09'),
(108, 49000, '2023-07-01', '2024-06-30'),
(109, 62000, '2020-03-14', '2021-03-13'),
(110, 58000, '2019-11-11', '2020-11-10'),

(111, 51000, '2021-08-22', '2022-08-21'),
(112, 54000, '2022-04-05', '2023-04-04'),
(113, 60000, '2020-10-30', '2021-10-29'),
(114, 52000, '2023-02-19', '2024-02-18'),
(115, 65000, '2019-06-25', '2020-06-24'),
(116, 48000, '2022-01-14', '2023-01-13'),
(117, 61000, '2020-08-08', '2021-08-07'),
(118, 50000, '2021-12-02', '2022-12-01'),
(119, 55000, '2023-05-27', '2024-05-26'),
(120, 59000, '2019-04-18', '2020-04-17'),

(121, 53000, '2022-09-09', '2023-09-08'),
(122, 56000, '2021-03-16', '2022-03-15'),
(123, 62000, '2020-01-05', '2021-01-04'),
(124, 54000, '2023-06-11', '2024-06-10'),
(125, 66000, '2019-07-23', '2020-07-22'),
(126, 50000, '2022-11-30', '2023-11-29'),
(127, 61000, '2020-05-19', '2021-05-18'),
(128, 52000, '2021-10-07', '2022-10-06'),
(129, 57000, '2023-08-03', '2024-08-02'),
(130, 68000, '2019-02-12', '2020-02-11');

select * from employees; 
select * from salaries;

-- Column Selection -- 
select first_name, last_name, gender from employees;

select e.first_name, e.last_name, s.salary, s.salary*1.1  new_salary from employees e join salaries s on e.emp_no = s.emp_no;

-- Applying WHERE Clause --
select first_name, gender, birth_date from employees where birth_date BETWEEN '1995-10-29' and '1999-01-20';
select e.first_name, e.last_name, s.salary from employees e join salaries s on e.emp_no = s.emp_no where s.salary = 50000;
select e.first_name, e.last_name, s.salary from employees e join salaries s on e.emp_no = s.emp_no where s.salary <= 50000;

select first_name, last_name from employees where first_name LIKE "__%a" and last_name LIKE "%___h" ;
select first_name, last_name from employees where first_name NOT LIKE "%__a" and last_name NOT LIKE "%__h" ;
select first_name, gender from employees where gender is null;
select first_name, gender from employees where last_name is not null;
select first_name, last_name from employees where first_name LIKE "__%a" or last_name LIKE "%___h" ;

-- Organizing Data -- 
select e.first_name, e.last_name, s.salary from employees e join salaries s on e.emp_no = s.emp_no order by s.salary DESC;
select e.emp_no,e.first_name, e.last_name, s.salary from employees e join salaries s on e.emp_no = s.emp_no
 order by s.salary DESC, e.emp_no ASC;
 
 -- Limit control --
select e.emp_no, e.first_name, e.last_name, s.salary from employees e left join salaries s on e.emp_no = s.emp_no order by s.salary DESC limit 10;
select e.emp_no, e.first_name, e.last_name, s.salary from employees e left join salaries s on e.emp_no = s.emp_no order by s.salary DESC limit 6 offset 4;

-- Data Validation -- 
SELECT  
  COUNT(*) AS total_filtered,
  MIN(s.salary) AS min_salary,
  MAX(e.hire_date) AS latest_hire
FROM employees e left join salaries s on e.emp_no = s.emp_no
WHERE hire_date BETWEEN '1990-01-01' AND '1999-12-31' AND last_name LIKE 'S%';

