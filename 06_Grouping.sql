-- 데이터의 그룹을 만드는 Group by 및 집계 학습

-- 홍길동의 이메일은 무엇인가?
-- 'SQL 입문' 과정의 과정 설명은 무엇인가?
-- 위 예시ㅓ럼 단순한 SELECT를 진행하였다.

-- 하지만 비즈니스의 의사결정에는 더 큰 그림이 필요하다.
-- ex) 우리 플랫폼의 총 사용자 수는 몇 명인가?
-- 가장 게시글을 많이 쓴 사람은 누구인가?

-- 집계함수 -> 데이터를 하나의 값으로 요약하기
/*
	집계함수란?
    여러 행의 데이터를 입력 받아 단 하나의 결과 값을 반환하는 
    함수이다.
    
    count(컬럼명): 해당 컬럼의 데이터 개수를 센다.(null 제외)
    sum(컬럼명): 해당 컬럼의 숫자 데이터의 합계 계산
    avg(컬럼명): 해당 컬럼의 숫자 데이터의 합계 계산
    max(컬럼명): 해당 컬럼의 데이터 중 최댓값을 찾는다. 
    min(컬럼명): 해당 컬럼의 데이터 중 최솟값을 찾는다.
*/

-- 우리 LMS 플랫폼의 전체 사용자 수 조회
select count(*) as '총 사용자 수' from users;

-- user_profiles 테이블에서 bio(자기소개)를 작성한 사용자는 몇명인지 조회
select count(bio)  from user_profiles;
select count(*)  from user_profiles where bio is not null;

-- courses 테이블에 과정을 등록한 교육자가 총 몇명인지 중복없이 계산 후 조회
select count(distinct author_id) as '교육자 수' from courses;

-- sum, avg, max, min
-- grades 등급 테이블에서 모든 제출물의 총점과 평균 점수를 조회하라.
select sum(score) '총점', avg(score) '평균 수준' from grades;
select max(score) '최고점수', min(score) '최저점수' from grades;

-- 에러케이스 비집계 컬럼과 집계함수 동시 사용 시 발생
-- 집계함수는 여러 행의 값을 하나의 결과로 요약한다.
-- 하지만 select 절에 집계 함수와 함계 Group by 절 없이 일반 컬럼(비집계)을 
-- 함께 명시하게 되면, 어떤 name 값을 count(*) 와 함께 묶어야 할 지 알 수 없어
-- 에러가 발생한다.

select name, count(*) as '총 사용자수' from users;

-- group by: 테이블의 데이터를 특정 컬럼을 기준으로 그룹을 조회

-- users 테이블에서 status 별로 사용자 몇명인지 조회
select status, count(*) as '사용자 수' from users group by status;

-- courses 테이블에서 각 교육자가 몇 개의 과정을 개설했는지 조회해라
select author_id '교육자' ,count(*) '개설과목 수' from courses group by author_id;

-- having 절
-- having  절은 where 절 처럼 조건을 작성할 때 기술한다.
-- 가장 큰 차이점은 where는 데이터를 그룹화 하기 전 필터링
-- having 절은 그룹화 후 집계 함수를 계싼한 후에 필터링

-- 개설 강좌 수가 3개 이상인 author_id와 개설 강좌 수 조회
select author_id '교육자' ,count(*) '개설과목 수' from courses group by author_id having `개설과목 수` >= 3;

-- 'completed'상태인 과정 중에서, 2명 이상의 학생이 등록한 과정(course_id)과 해당 학생 수를 조회한다.
select * from enrollments;
select course_id '과정' ,count(user_id) '학생수' from enrollments where status = 'completed'
group by `과정` having  `학생수` >= 2;

 
select
	date_format(created_at,'%Y-%m') '가입 월',
    count(*) as '가입자 수' 
from users 
where created_at>='2024-01-01' and created_at<'2025-01-01'
group by 
	`가입 월`
having
	`가입자 수`>=15;