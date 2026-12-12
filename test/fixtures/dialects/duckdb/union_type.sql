CREATE TABLE tbl1 (u UNION(num INTEGER, str VARCHAR));

INSERT INTO tbl1 VALUES (1), ('two'), (union_value(str := 'three'));

SELECT union_extract(u, 'str') AS str
FROM tbl1;

SELECT u.str
FROM tbl1;

SELECT CAST(union_value(b := 2) AS UNION(a INTEGER, b INTEGER));

SELECT u::UNION(num INTEGER, str VARCHAR, flag BOOLEAN)
FROM tbl1;
