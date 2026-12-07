-- https://docs.snowflake.com/en/sql-reference/operators-flow
SHOW WAREHOUSES
->> SELECT "name", "state", "type", "size" FROM $1;

SHOW TABLES LIKE 'orders%' ->> SELECT "name" FROM $1 WHERE "rows" > 0 ORDER BY "name" LIMIT 10;

DESCRIBE TABLE my_table ->> SELECT "name" FROM $1;

LIST @my_stage ->> SELECT "name" FROM $1;

CALL my_procedure(1) ->> SELECT * FROM $1 AS results;

SELECT * FROM dept WHERE dname = 'SALES'
->> SELECT * FROM emp WHERE deptno IN (SELECT deptno FROM $1)
->> SELECT e.ename, d.dname FROM $1 AS e INNER JOIN $2 AS d ON e.deptno = d.deptno
->> WITH t AS (SELECT ename FROM $1) SELECT COUNT(*) FROM t;

SELECT a FROM t1 UNION ALL SELECT a FROM t2 ->> SELECT MAX(a) FROM $1;

SELECT FILTER(a, x -> x > 1), TRANSFORM(a, x->x + 1) FROM t ->> SELECT * FROM $1;

-- the $1 in the select list is a column, the $4 in the from clause is a result
CREATE OR REPLACE TABLE pipe_dml (a INT, b INT)
->> BEGIN TRANSACTION
->> INSERT INTO pipe_dml VALUES (1, 2), (2, 3)
->> DELETE FROM pipe_dml WHERE a = 1
->> UPDATE pipe_dml SET b = 2 WHERE a = 2
->> COMMIT
->> SELECT (SELECT $1 FROM $4) AS inserted, (SELECT $1 FROM $3) AS deleted
->> DROP TABLE pipe_dml
->> SELECT * FROM $2;

BEGIN
    SHOW TABLES ->> SELECT "name" FROM $1;
    IF (x = 1) THEN
        SHOW VIEWS ->> INSERT INTO view_log SELECT "name" FROM $1;
    END IF;
END;
