-- first_name 열을 조회
SELECT first_name FROM customer;

-- 2개의 열을 조회
SELECT first_name, last_name FROM customer;

-- 전체 열 조회
SELECT * FROM customer;

-- customer 테이블의 열 정보 를 조회
SHOW COLUMNS FROM sakila.customer;

-- WHERE절, =연산자로 특정 값 조회
SELECT * FROM customer WHERE first_name = 'MARIA';

-- address_id가 200인 행을 조회
SELECT * FROM customer WHERE address_id = 200;

-- address_id가 200 미만인 행을 조회
SELECT * FROM customer WHERE address_id < 200;

-- first_name이 MARIA인 행을 조회
SELECT * FROM customer WHERE first_name = 'MARIA';

-- first_name이 MARIA 미만인 행을 조회
SELECT * FROM customer WHERE first_name < 'MARIA';

-- payment_date가 2005-07-09 13:24:07인 행을 조회
SELECT * FROM payment WHERE payment_date = '2005-07-09 13:24:07';

-- payment_date가 2005년 7월 9일 미만인 행을 조회
SELECT * FROM payment WHERE payment_date < '2005-07-09';

-- 정해진 범위에 해당하는 데이터 조회
SELECT * FROM customer WHERE address_id BETWEEN 5 AND 10;

-- 2005년 6월 17일 ~ 2005년 7월 19일을 포함한 날짜 조회
SELECT * FROM payment WHERE payment_date BETWEEN '2005-06-17' AND '2005-07-19';

-- 정확한 날짜 조회
SELECT * FROM payment WHERE payment_date = '2005-07-08 07:33:56';

-- first_name 열에서 M ~ O 범위의 데이터 조회
SELECT * FROM customer
WHERE first_name BETWEEN 'M' AND 'O';

-- first_name 열에서 M ~ O 범위의 값을 제외한 데이터 조회
SELECT * FROM customer
WHERE first_name NOT BETWEEN 'M' AND 'O';

-- 두 조건을 만족하는 데이터 조회 
SELECT * FROM city WHERE city = 'Sunnyvale' and country_id = 103;

-- 두 개의 비교 연산식을 만족하는 데이터 조회
SELECT * FROM payment
WHERE payment_date >= '2005-06-01' AND payment_date <= '2005-07-05';

-- 한 조건을 만족한 경우 데이터 조회
SELECT * FROM customer
WHERE first_name = 'MARIA' OR first_name = 'LINDA';

-- OR를 두 개 이상 사용한 경우
SELECT * FROM customer
WHERE first_name = 'MARIA' OR first_name = 'LINDA' OR first_name = 'NANCY';

-- IN을 활용한 데이터 조회
SELECT * FROM customer
WHERE first_name IN ('MARIA', 'LINDA', 'NANCY');

-- 요구 사항을 반영해 작성한 쿼리
SELECT * FROM city
WHERE country_id IN (103, 86) AND city IN ('Cheju', 'Sunnyvale', 'Dallas');

-- address2 열에서 NULL인 데이터 조회
SELECT * FROM address WHERE address2 IS NULL;

-- address2 열에서 NULL이 아닌 데이터 조회
SELECT * FROM address WHERE address2 IS NOT NULL;

-- address2 열에서 NULL이 아닌 데이터 조회
SELECT * FROM address WHERE address2 = '';

-- first_name 열을 기준으로 정렬
SELECT * FROM customer ORDER BY first_name;

-- last_name 열을 기준으로 정렬
SELECT * FROM customer ORDER BY last_name;

-- store_id, first_name 순으로 데이터 정렬
SELECT * FROM customer ORDER BY store_id, first_name;

-- first_name, store_id 순으로 데이터 정렬
SELECT * FROM customer ORDER BY first_name, store_id;

-- first_name 열을 오름차순으로 정렬
SELECT * FROM customer ORDER BY first_name ASC;

-- first_name 열을 내림차순으로 정렬
SELECT * FROM customer ORDER BY first_name DESC;

-- ASC와 DESC를 조합하여 데이터 정렬
SELECT * FROM customer ORDER BY store_id DESC, first_name ASC;

-- LIMIT으로 상위 10개의 데이터 조회
SELECT * FROM customer ORDER BY store_id DESC, first_name ASC LIMIT 10;

-- LIMIT으로 101번째부터 10개의 데이터 조회
SELECT * FROM customer ORDER BY customer_id ASC LIMIT 100, 10;

-- 데이터 100개 건너뛰고 101번째부터 데이터 10개 조회
SELECT * FROM customer ORDER BY customer_id ASC LIMIT 10 OFFSET 100;