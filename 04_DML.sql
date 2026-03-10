-- 데이터 조작어(Data Mnipulation Language)
-- DML이란?
-- DML은 테이블의 데이터를 관리하기 위한 SQL의 한 구문이다.
-- 데이터의 전체 생명주기, 즉 생성 수정 삭제를 담당하며, 빈번하게 사용되는 명령어이다.

-- 1. INSERT: 테이블에 새로운  row(행)을 추가한다.
-- 2. UPDATE: 기존 행의 열(Column) 값을 수정한다.
-- 3. DELETE: 테이블에서 특정 행을 삭제한다.

-- ~' 백틱으로 기존에 사용중인 예약어가 있다면 감싸서 사용을 할 수 있다.
INSERT INTO users(`email` , `name`) VALUES('email@gmai.com','김용준');

-- 에러케이스 확인1
-- 데이터를 삽입할 때 Error가 정말 많이 발생한다.
-- 항상 확인해야 하는 건, 기존 테이블 생성 시 제약조건을 확인해보자
-- email은 unique제약조건이 걸려있기 때문에 중복된 이메일은 허용하지 않는다.
INSERT INTO users(`email` , `name`) VALUES('email@gmai.com','신규회원');

-- 에러케이스 확인2
-- name 컬럼은 NotNull 제약조건이 걸려있으며, Default 설정이 안되어 있다.
-- 따라서 Insert 시 값을 전달해주지 않으며 1364에러가 발생한다.
INSERT INTO users(`email` , `name`) VALUES('email3@gmai.com');

-- foreign key 참조 무결성 제약조건 삽입
INSERT INTO courses (`author_id`,`title`,`description`)
VALUES (1,'새로운 제목','설명 구문');

-- 에러 케이스3
-- users 테이블에 존재하지 않는 user_id(999)를 author_id로 사용하고 있다.
-- 에러의 원인은 couses 테이블의 author_id는 실제 users 테이블의 user_id를 
-- 참조하는 foreign key 제약조건을 가지고 있다.
INSERT INTO couses(`author_id`,`title`,`description`)
VALUES(999,'새로운 제목','설명 구문');

-- INSERT INTO [삽입할 테이블명](컬럼명 기술) VALUES(컬럽에 넣을 값 기술);
-- UPDATE란?
-- 이미 존재하는 행의 데이터를 새로운 값으로 변경하는 명령어이다.
-- EX) 이학습 학생의 이름을 이성장으로 개명하거나, 과정의 설명이 변경되 ㄹ때 사용한다.

-- 테이블 정보 확인용 구문
select * FROM users;

-- UPDATE 시 가장 유의해야 하는 점
-- WHERE 조건절을 생략을 하게 되면, 테이블의 모든 행이 set한 값으로 
-- 변경되는 대참사가 발생한다.
-- 따라서 실무에서는 update 진행 전, where 조건절을 Sselect를 진행 후 
-- 작성하게 된다. 
update users
SET `name` = '홍길순'
where `user_id` = 1;

-- 동시에 여러 컬럼을 수정하는 방법

select * from courses;
update courses
SET `title` = 'SQL 혼자공부',
	`description` = 'SQL 기초와 입문!'
where `course_id` = 1;

-- Delete란?
-- 테이블에서 특정 행을 삭제하는 명령어이다.
-- 사용자가 탈퇴하거나, 게시글을 삭제했거나, 과정이 폐깡 될 때 사용한다.
-- DELETE 절에서 WHERE 조건절을 작성하지 않으면 모든 데이터가 삭제된다.
-- 따라서 UPDATE 구문과 마찬가지로 SELECT 를 통해 삭제 대상을 우선 탐색하자
DELETE FROM  users
WHERE email = 'emai@gmail.com';


-- 에러케이스4
-- user_id = 1인 사용자는 couses 테이블에서 참조하고 있다.
-- users 테이블에서 couses 테이블에 user_id 컬럼을 fk로 주고 있다.
-- 자식 테이블(couses)/ 부모테이블(users)
-- 부모 테이블에 값을 삭제하려면, fk 제약조건에 의해 삭제가 거부된다.
-- 거부되는 이유는 '고아 데이터(작성자가 없는 과정)' 발생을 막기 위함이다.
DELETE FROM users
WHERE USER_ID = 1;



