use employee;

-- 1.
select * from employee;

-- 2, 
select EMP_ID,EMP_NAME FROM employee;

-- 3.
 select * from employee where dept_code = 'D9';
 
 -- 4.
 SELECT EMP_ID, EMP_NAME, DEPT_CODE,SALARY 
 FROM employee where salary >= 3000000;
 
 -- 5.
SELECT EMP_NAME, DEPT_CODE,SALARY 
 FROM employee where salary >= 2000000 and dept_CODE = 'D6';
 
 -- 6. 
 select emp_id,emp_name,salary,bonus from employee where bonus is null;
 
 -- 7.
select emp_id,emp_name,salary,dept_code,job_code
from employee
where salary>=3500000;

-- 8.
select emp_id,emp_name,hire_date from employee where emp_name like '김%';

-- 9.
select emp_name,emp_no,dept_code from employee where emp_name like '%하%';

-- 10
select * from employee;
select emp_id,emp_name,phone from employee where phone like '___9%'; 

-- 11.
select emp_id, emp_name, phone from employee where phone like '___9_______';

-- 12.
SELECT * FROM EMPLOYEE;
select emp_name,DEPT_code,salary from employee 
where DEPT_code in ('D6','D8');

-- 13. 
SELECT emp_id, emp_name,email FROM EMPLOYEE where emp_name not like '이%';

-- 14.
select * from employee;
select emp_name, salary,job_code from employee
where (job_code = 'J2' AND SALARY >=2000000) or (job_code = 'J7');

-- 15.
SELECT emp_name,salary,job_code from employee where (job_code IN ('J7','J2')) AND (SALARY>2000000);
