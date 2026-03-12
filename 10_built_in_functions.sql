-- 문자열, 숫자, 날짜, 조건 함수 등
-- 가장 많이 쓰이는 내장 함수를 학습한다.

-- 문자열 관련 내장 함수

-- concat: 여러 문자열을 하나로 합치기
-- user 테이블에서 사용자의 이름, 이메일, 이름(이메일)을 조회하라.
select 
name,email,concat(name, '(',email,')') as '이름(이메일)'
from users;

-- substring: 문자열의 일부를 잘라낸다.
-- substring(문자열, 시작위치, 길이)
-- locate: 특정 문자열이 다른 문자열 내부에서 처음으로 나타나는 위치 반환

select
email,substring(email,1,locate('@',email)-1) 
from users;

-- length/ char_length
-- 바이트 단위/ 글자 수 단위
select name, length(name) as '이름(byte)', char_length(name) as '이름 글자수'
from users;

-- replace: 문자열의 일부를 다른 문자열로 바꾼다.
select 
email,
replace(email,'example.com', 'wanted.co.kr') as '변경 후'
from users;


-- 숫자 관련 내장 하뭇
-- round, ceil, floor
-- 반올림, 올림, 내림
select 
	score,
    round(score,1),
    ceil(score),
    floor(score)
from grades
where grade_id = 7;


-- 날짜/시간 관련 내장 함수
-- now, curdate, curtime
select now(),curdate(), curtime();

select 
	created_at as '원본날짜',
    year(created_at),
    month(created_at),
    day(created_at)
from users;
    

-- date_format: 날짜 데이터를 원하는 문자열 형식으로 변환
-- (포맷팅 형식: %Y(4자리 년도), %m월, %d일, %H 24시, %i분, %s초)
select
    created_at,
    date_format(created_at, '%Y년 %m월 %d일') as 가입일
from users;


-- 조건 함수(빈도 높을 수 있음)
-- if-else

-- user_profiles 테이블에서 bio(자기소개) null인 경우,
-- null 대신 '자기소개서 미작성'이라고 표시해보자.
select 
user_id,ifnull(bio,'자기소개서 미작성') as '자기소개'
from user_profiles;


-- case: 복잡한 조건부 로직을 작성한다.
-- courses 테이블의 status 값에 따라 '게시됨', '초안'으로 알아보기 쉽게 조회
select 
	title,
	status,
	case
		when status = 'published' then '게시됨'
        when status = 'draft' then '초안'
        else '기타'
	end as '과정 상태'
 from courses;
 
 
 -- grade 테이블의 점수에 따라서 95점 이상 A+ 90 -> A, 85 -> B+,80 -> B, 70 -> C 그 밑 D
 -- 		이름    점수   등급
 -- 예상 결과: 김용준  97     A+
select 
	u.name '이름',
	g.score '점수',
	case
		when score >= 95 then 'A+'
		when score >= 90 then 'A'
		when score >= 85 then 'B+'
		when score >= 80 then 'B'
		when score >= 70 then 'C'
        else 'D'
	end as '등급'
 from users u inner join grades g on u.user_id = g.user_id;