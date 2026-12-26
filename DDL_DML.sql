CREATE DATABASE DoitSQL;

use DoitSQL;

DROP DATABASE DoitSQL;

CREATE DATABASE doitsql;
USE doitsql;

CREATE TABLE doit_create_table (
col_1 INT,
col_2 VARCHAR(50),
col_3 DATETIME
);

DROP TABLE doit_create_table;

CREATE TABLE doit_dml (
col_1 INT,
col_2 VARCHAR(50),
col_3 DATETIME
);

INSERT INTO doit_dml (col_1, col_2, col_3) VALUES (1, 'SQL', '2026-03-02');

SELECT * FROM doit_dml;

-- 데이터 유형 불일치로 인한 오류 발생 예
-- INSERT INTO doit_dml (col_1) VALUES ('oracle');

INSERT INTO doit_dml VALUES (4, 'SQLlite', '2020-01-30');
SELECT * FROM doit_dml;

/*
열 개수 불일치로 인한 오류 발생
INSERT INTO doit_dml VALUES (4, 'PostgreSQL')
*/

INSERT INTO doit_dml (col_1, col_2) VALUES (4, 'PostgreSQL');
SELECT * FROM doit_dml;

INSERT INTO doit_dml (col_1, col_3, col_2) VALUES (8, '2021-02-01', 'SQL Server');
SELECT * FROM doit_dml;

INSERT INTO doit_dml (col_1, col_2, col_3) VALUES (9, 'kim','2015-03-03'), (10, 'park', '2016-06-16');
SELECT * FROM doit_dml;

-- NULL을 허용하지 않는 데이터 생성 후 NULL 삽입 시 오류가 발생한 예
CREATE TABLE doit_notnull (
col_1 INT,
col_2 VARCHAR(50) NOT NULL
);
-- INSERT INTO doit_notnull (col_1) VALUES (1);
DROP TABLE doit_notnull;

UPDATE doit_dml SET col_2 = '데이터 수정'
WHERE col_1 = 4;
SELECT * FROM doit_dml;

set SQL_SAFE_UPDATES = 1;
set SQL_SAFE_UPDATES = 0;

UPDATE doit_dml SET col_1 = col_1 + 10;
SELECT * FROM doit_dml;

DELETE FROM doit_dml WHERE col_1 = 14;
SELECT * FROM doit_dml;

DELETE FROM doit_dml;
SELECT * FROM doit_dml;

DROP TABLE doit_dml;

TRUNCATE TABLE doit_dml;