-- 첫 번째 글자가 A로 시작하는 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'A%';

-- 첫 번째 글자가 AA로 시작하는 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'AA%';

-- A로 끝나는 모든 데이터 조회
SELECT * FROM customer WHERE first_name LIKE '%A';

-- RA로 끝나는 모든 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'RA%';

-- A를 포함한 모든 데이터 조회
SELECT * FROM customer WHERE first_name LIKE '%A%';

-- 첫 번째 글자가 A로 시작하지 않는 데이터만 조회
SELECT * FROM customer WHERE first_name NOT LIKE 'A%';

-- 특수 문자를 포함한 임의의 테이블 생성
WITH CTE (col_1) AS (
SELECT 'A%BC' UNION ALL
SELECT 'A_BC' UNION ALL
SELECT 'ABC'
)
-- 특수 문자 %를 포함한 데이터 조회
SELECT * FROM CTE WHERE col_1 LIKE '%#%%' ESCAPE '#';

-- ESCAPE와 !로 특수 문자 %를 포함한 데이터 조회
WITH CTE (col_1) AS (
SELECT 'A%BC' UNION ALL
SELECT 'A_BC' UNION ALL
SELECT 'ABC'
)
SELECT * FROM CTE WHERE col_1 LIKE '%!%%' ESCAPE '!';

-- A로 시작하면서 문자열 길이가 2인 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'A_';

-- A로 시작하면서 문자열 길이가 3인 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'A__';

-- A로 끝나면서 문자열 길이가 3인 데이터 조회
SELECT * FROM customer WHERE first_name LIKE '__A';

-- A로 시작하고 A로 끝나면서 문자열 길이가 4인 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'A__A';

-- 문자열 길이가 5인 데이터 조회
SELECT * FROM customer WHERE first_name LIKE '_____';

-- A_R로 시작하는 문자열 조회
SELECT * FROM customer WHERE first_name LIKE 'A_R%';

-- __R로 시작하는 문자열 조회
SELECT * FROM customer WHERE first_name LIKE '__R%';

-- A로 시작하면서 R_로 끝나는 문자열 조회
SELECT * FROM customer WHERE first_name LIKE 'A%R_';

-- ^,|,$를 사용해 데이터 조회
SELECT * FROM customer WHERE first_name REGEXP '^K|%N';

-- [...]를 사용해 데이터 조회
SELECT * FROM customer WHERE first_name REGEXP 'K[L-N]';

-- [^...]를 사용해 데이터 조회
SELECT * FROM customer WHERE first_name REGEXP 'K[^L-N]';

-- %와 [...]을 사용해 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'S%' AND first_name REGEXP 'A[L-N]';

-- 와일드카드 조합으로 데이터 조회
SELECT * FROM customer WHERE first_name LIKE '_______' AND first_name REGEXP 'A[L-N]' AND first_name REGEXP 'O$';

-- special_features 열의 데이터를 그룹화
SELECT special_features FROM film GROUP BY special_features;

-- rating 열의 데이터 그룹화
SELECT rating FROM film GROUP BY rating;

-- special_features, rating 열 순서로 데이터를 그룹화
SELECT special_features, rating FROM film GROUP BY special_features, rating;

-- rating, special_features 열 순서로 데이터 그룹화
SELECT rating, special_features FROM film GROUP BY special_features, rating;

-- COUNT 함수로 그룹에 속한 데이터 개수 세기
SELECT special_features, COUNT(*) AS cnt FROM film GROUP BY special_features;

-- 두 열의 데이터 그룹에 속한 데이터 개수 세기
SELECT special_features, rating, COUNT(*) AS cnt FROM film
GROUP BY special_features, rating ORDER BY special_features, rating, cnt DESC;

-- SELECT 문과 GROUP BY 절의 열 이름을 달리할 경우
-- SELECT special_features, rating, COUNT(*) AS cnt FROM film GROUP BY rating;

-- rating 열에서 G인 데이터만 필터링
SELECT special_features, rating FROM film
GROUP BY special_features, rating
HAVING rating = 'G';

-- special_features 열에서 데이터 개수가 70보다 큰 것만 필터링
SELECT special_features, COUNT(*) AS cnt FROM film
GROUP BY special_features
HAVING cnt > 70;

-- 그룹화하지 않은 열을 필터링할 경우
-- SELECT special_features, COUNT(*) AS cnt FROM film
-- GROUP BY special_features
-- HAVING rating = 'G';

-- 오류 없이 필터링할 경우
SELECT special_features, rating, COUNT(*) AS cnt FROM film
GROUP BY special_features, rating
HAVING rating = 'R' AND cnt > 8;

-- 두 열의 데이터 중복 제거 ( 비교할 거면 81번 줄 참고 )
SELECT DISTINCT special_features, rating FROM film;

-- DISTINCT 문에 COUNT 함수를 사용할 경우
-- SELECT DISTINCT special_features, rating, COUNT(*) AS cnt FROM film;
