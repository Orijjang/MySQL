/*
	날짜 : 2025/08/08
    이름 : 김대현
    내용 : 연습문제 실습
*/

USE study;
CREATE DATABASE study;
USE study;
CREATE TABLE TBlUser (
  user_id varchar(10) primary key,
  user_name varchar(10) not null,
  user_hp char(13),
  user_age int,
  user_addr varchar(100)
);

CREATE TABLE TblProduct (
  prod_no      INT PRIMARY KEY,
  prod_name    VARCHAR(20),
  prod_price   INT,
  prod_stock   INT,
  prod_company VARCHAR(20),
  prod_date    DATE
);

insert into TBlUser values ('p101', '김유신', '010-1234-1001', 25, '경남 김해시');
insert into TBlUser values ('p102', '김춘추', '010-1234-1002', 23, '경남 경주시');
insert into TBlUser values ('p103', '장보고', null, 31, '전남 완도군');
insert into TBlUser values ('p104', '강감찬', null, null, '서울시 중구');
insert into TBlUser values ('p105', '이순신', '010-1234-1005', 50, null);


insert into TblProduct values ('1001', '냉장고', 800000, 25, 'LG전자', '2022-01-06');
insert into TblProduct values ('1002', '노트북', 1200000, 120, '삼성전자', '2022-01-07');
insert into TblProduct values ('1003', '모니터', 350000, 35, 'LG전자', '2023-01-13');
insert into TblProduct values ('1004', '세탁기', 1000000, 80, '삼성전자', '2021-01-01');
insert into TblProduct values ('1005', '컴퓨터', 1500000, 20, '삼성전자', '2023-01-01');
insert into TblProduct values ('1006', '휴대폰', 950000, 102, null, NULL);

select * from tbluser;
select user_name from tbluser;
select user_name, user_hp from tbluser;
select * from tbluser where user_id='p102';
select * from tbluser where user_id='p104' or user_id = 'p105';
SELECT * FROM TblUser WHERE user_addr='부산시 금정구';
select * from tbluser where user_age > 30;
select * from tbluser where user_hp is null;
update tbluser set user_Addr='부산시 진구' where user_id='p105';
DELETE FROM TblUser WHERE user_id='p103';
SELECT * FROM TblProduct;
SELECT prod_name FROM TblProduct;
SELECT prod_name, prod_company, prod_price FROM TblProduct;
SELECT * FROM TblProduct WHERE prod_company='LG전자';
SELECT * FROM TblProduct WHERE prod_company='삼성전자';
UPDATE TblProduct SET 
   prod_company='삼성전자', 
   prod_date='2024-01-01' 
           WHERE 
   prod_no=1006;