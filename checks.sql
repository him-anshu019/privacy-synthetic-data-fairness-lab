CREATE DATABASE IF NOT EXISTS adult_db;

USE adult_db;

SELECT 'train' AS table_name, COUNT(*) AS total_rows FROM train
UNION ALL
SELECT 'test', COUNT(*) FROM test;

SELECT * FROM train LIMIT 10;

CREATE OR REPLACE VIEW adult_all AS
SELECT *, 'train' AS source FROM train
UNION ALL
SELECT *, 'test' AS source FROM test;

SELECT source, COUNT(*) FROM adult_all GROUP BY source;

SELECT 'train rows' AS check_name, COUNT(*) AS result FROM train
UNION ALL
SELECT 'test rows', COUNT(*) FROM test
UNION ALL
SELECT 'bad train labels', COUNT(*) FROM train
    WHERE income NOT IN ('<=50K', '>50K')
UNION ALL
SELECT 'bad test labels', COUNT(*) FROM test
    WHERE income NOT IN ('<=50K', '>50K')
UNION ALL
SELECT 'missing values in train', COUNT(*) FROM train
    WHERE workclass IS NULL OR occupation IS NULL
       OR native_country IS NULL
UNION ALL
SELECT 'bad ages in train', COUNT(*) FROM train
    WHERE age NOT BETWEEN 17 AND 90;
    
CREATE OR REPLACE VIEW income_by_group AS
SELECT sex, race, COUNT(*) AS people,
       ROUND(AVG(income = '>50K') * 100, 2) AS pct_over_50k
FROM train
GROUP BY sex, race;

CREATE OR REPLACE VIEW income_by_education AS
SELECT education_num, COUNT(*) AS people,
       ROUND(AVG(income = '>50K') * 100, 2) AS pct_over_50k
FROM train
GROUP BY education_num;

SELECT * FROM income_by_group ORDER BY sex, race;
SELECT * FROM income_by_education ORDER BY education_num;   

SELECT 'missing values in test' AS check_name, COUNT(*) AS result FROM test
    WHERE workclass IS NULL OR occupation IS NULL
       OR native_country IS NULL
UNION ALL
SELECT 'bad ages in test', COUNT(*) FROM test
    WHERE age NOT BETWEEN 17 AND 90; 
    