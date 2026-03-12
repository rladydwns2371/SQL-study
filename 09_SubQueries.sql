	-- 쿼리 내부에 또 다른 쿼리
    
    -- sql 기초 강의를 수강하는 학생들의 평균 점수보다 높은 점수를
    -- 받은 학생의 이름은 무엇인가?
    
    -- 1. sql 기초 강의 수강생들의 평균 점수 구하기 ex) 평균 85
    -- 2. 1단계에서 도출된 85점보다 높은 점수를 받은 학생 조회
    
    -- where 조건절에서 사용하는 서브쿼리
    -- '홍길동' 사용자와 같은 해에 가입한 모든 사용자의 이름과 가입일 조회
    
    select * from users;
    select name, created_at from users 
    where year(created_at) = (select year(created_at) from users where name = '홍길동');   
    
    -- 다중행 서브쿼라
    -- 서브쿼리가 여러개의 행을 결과로 반활할 때를 의미한다.
	-- in, amy, all 과 같은 연산자와 함께 사용한다
    
    -- 'Python' 태그가 붙은 과정을 수강신청한 모든 학생의 user_id와 name, couse_id조회하라
    -- enrollments, tags,courses join 연산됨
    -- 1.
    select 
		u.user_id,
        u.name,
        e.course_id
	from users u
    join enrollments e on u.user_id = e.user_id
    where e.course_id in(
    -- 여기서 도출해야 하는값은 course_id가 Python 태그를 포함하고 있는 것을 판단,
	select 
    c.course_id
    from courses c
    join course_tags ct on (c.course_id = ct.course_id)
    join tags t on (ct.tag_id = t.tag_id)
    where t.name like '%Python%'
    );
    
    
    -- from 절에 사용하는 서브쿼리(인라인 view)
    -- from 테이블
    -- 마치 하나의 테이블처럼 쿼리의 결과를 사용하는 것이다.
    
    -- 각 교육자별로 개설한 과정 수를 계산한 결과를 가상 태이블로 남들고,
    -- 이 가상 테이블과 users 테이블을 조인하여, 교육자 이름과 개설 과정 수를 조회하라.
    select 
    u.name as '교육자 이름',
    author_status.course_count as '개설 과정 수'
    from users u
    join (select author_id, count(*) as course_count
    from courses
    group by author_id) as author_status on u.user_id = author_status.author_id
    order by
		'개설 과정 수' desc;
  