/*
	날짜 : 2025/08/08
    이름 : 김대현
    내용 : 3장 제약조건 실습
*/

-- 실습 3-1
create table user2 (
	uid varchar(10) primary key,
    name varchar(10),
    birth char(10),
    addr varchar(50)
    );
        
-- 실습 3-2
    insert into user2 values ('a101', '김유신', '1999-09-19','김해시');
    
-- 실습 3-3
create table user3 (
	uid varchar(10) primary key,
    name varchar(10),
    birth char(10),
    hp char(13) unique,
    addr varchar(50)
);

-- 실습 3-4
insert into user3 values ('a101', '김유신', '1999-09-19', '010-1234-1001', '김해시');
insert into user3 values ('a102', '김춘추', '1999-09-20', '010-1234-1002', '경주시');
insert into user3 values ('a103', '장보고', '1999-01-20', null , '완도시');
insert into user3 values ('a104', '강감찬', '1999-01-20', null, '서울시');

-- 실습 3-5
create table parent (
	pid varchar(10) primary key,
	name varchar(10),
    birth char(10),
    addr varchar(100)
    );
create table child (
	cid	varchar(10) primary key,
    name varchar(10),
    hp char(13) unique,
    parent varchar(10),
    foreign key (parent) references parent (pid) -- 존재하지 않는 parent 의 pid값 입력을 차단
);

-- 실습 3-6
insert into parent values ('p101', '홍길동', '1999-09-09', '부산시');
insert into child values ('c101', '홍아들', '010-1234-2001', 'p101');
insert into child values ('c102', '김아들', '010-1234-3001', 'p110');

-- 실습 3-7
create table user4 (
	uid varchar(10) primary key, -- pk 는 not null
    name varchar(10) not null, -- 반드시 입력 허용
    gender char(1), -- 모든 컬럼은 default는 null;
 age INT DEFAULT 1,
 hp CHAR(13) UNIQUE,  -- unique  는 default 는 null
addr varchar(20) 
);
 
-- 실습 3-8
-- 실습 3-9
 CREATE TABLE User5(
 seq 
INT PRIMARY KEY AUTO_INCREMENT,
 name 
VARCHAR(10) NOT NULL,
 gender CHAR(1) CHECK (gender IN ('M', 'F')),
 age INT DEFAULT 1 CHECK (age > 0 AND age < 100),
 addr varchar(20)
);

-- 실습 3-10
insert into user5 (name, gender, age, addr) values ('김유신', 'M', 23, '김해시');



