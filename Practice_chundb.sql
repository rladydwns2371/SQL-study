-- level 1

-- 1.
select department_name '학과명', category '계열' 
from tb_department;

-- 2.
select concat(department_name, '의 정원은', Capacity,'명 입니다.') 
as '학과별 정원'
from tb_department;

-- 3.
select * from tb_class;
select * from tb_student s join tb_department d
on s.department_no = d.department_no
where d.department_name = '국어국문학과'
and substring(s.student_ssn,8,1) in ('2','4')
and s.absence_yn = 'Y';

select s.student_name
from tb_student s 
join tb_department d
    on s.department_no = d.department_no
where d.department_name = '국어국문학과'
and mod(substring(s.student_ssn,8,1),2) = 0
and s.absence_yn = 'Y';

-- 4.
select student_name from tb_student 
where student_no in ('A513079', 'A513090', 'A513091', 'A513110', 'A513119')
order by student_name desc;

-- 5.
select department_name,category 
from tb_department
where capacity between 20 and 30;
-- 심화버전(2022)
select d.department_name '학과명',d.category '계열', y.`입학정원`  from tb_department d join
(select department_no,count(*) '입학정원' from tb_student where year(entrance_date) = 2022
 group by department_no)  y
 on d.department_no = y.department_no; 
 
 
 -- 6.
 select professor_name from tb_professor 
 where department_no is null;


-- 7.
select student_name '학생명' from tb_student 
where department_no is null;

-- 8.
select class_no from tb_class
where preattending_class_no is not null;


-- 9 .
select distinct(category) from tb_department;


-- 10.
select * from tb_student;

select student_no,student_name,student_ssn, student_address from tb_student
where student_address like '%전주%'
and year(entrance_date) = 2019
and absence_yn = 'N';

-- LEVEL2

-- 1. 
select student_no '학번',student_name '이름', date_format(entrance_date,'%Y-%m-%d') 입학년도 from tb_student 
where department_no = 002
order by `입학년도`;

-- 2.
select professor_name,professor_ssn from tb_professor
 where char_length(professor_name) != 3;
 
-- 3.
select substring(professor_ssn,8,1) from tb_professor;
select professor_name '교수이름',(126 - substring(professor_ssn,1,2)) as  '나이' 
from tb_professor
where mod(substring(professor_ssn,8,1),2) = 1
order by `나이`;


-- 4.
select professor_name,substr(professor_name,-2,2) '이름' from tb_professor;


-- 5.
select
    student_no,
    student_name
from tb_student
where year(entrance_date) >
(
    case
        when substring(student_ssn,8,1) in ('1','2')
            then 1900 + substring(student_ssn,1,2)
        else
            2000 + substring(student_ssn,1,2)
    end
) + 19;


-- 6.
select dayname('2020-12-25');

-- 8.
select round(avg(point),1) from tb_grade group by student_no having student_no = 'A517178';

-- 9.
select department_no '학과번호', count(*) '학생수(명)' from tb_student group by department_no;

-- 10
select COUNT(*) '학생수' from tb_student where coach_professor_no is null;

-- 11
select * from tb_grade;
SELECT substring(term_no,1,4) '년도', 
round(avg(point),1) '년도별 평점' 
from tb_grade where student_no = 'A112113' 
group by substring(term_no,1,4);


-- 12.
select department_no '학과코드명',count(0) '휴학생 수' 
from tb_student where absence_yn = 'Y' group by department_no;

-- 13.
select student_name '동일이름',count(*) '동명인 수' from tb_student group by student_name having count(*)>1;

-- 14.
select * from tb_grade;

select 
    substring(term_no,1,4) as year,
    substring(term_no,5,2) as term,
    round(avg(point),1) as total_score
from tb_grade
where student_no = 'A112113'
group by 
    substring(term_no,1,4),
    substring(term_no,5,2)
with rollup;