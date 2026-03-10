-- 1.
select emp_name '사원명', substr(emp_no,1,2) '생년', substr(emp_no,3,2) '생월', substr(emp_no,5,2) '생일' 
from employee;

-- 2.
select year(hire_date) '입사년도', month(hire_date) '입사월', 
day(hire_date) '입사일'
 from employee;
 
 -- 3.
 select * from employee where substr(emp_no,8,1) =2;
 
 -- 4.
 select emp_name, replace(emp_no,substr(emp_no,8,7),'*******') from employee;
 
 -- 5.
 select EMP_NAME, substr(EMAIL,1,LOCATE('@',email)-1) from employee;
 
 -- 6.
 SELECT EMP_NAME,HIRE_DATE, DATE_ADD(hire_date, INTERVAL 6 MONTH) FROM EMPLOYEE;
 
 -- 7.
SELECT *
FROM employee
WHERE TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) >= 20;

-- 8.
SELECT EMP_NAME,HIRE_DATE, curdate() - HIRE_DATE FROM EMPLOYEE;

-- 9.
SELECT EMP_NAME, HIRE_DATE,YEAR(curdate()) - YEAR(HIRE_DATE) '근무년도' FROM EMPLOYEE;

-- 10.
select * from employee where  mod(emp_id,2) =1;


