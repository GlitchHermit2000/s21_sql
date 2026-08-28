CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE (numbers INTEGER) AS $$
    WITH RECURSIVE fibonacci AS (
        SELECT 
            0 AS x,
            1 AS y
        UNION ALL
        SELECT
            y,
            x + y
        FROM fibonacci
        WHERE y < pstop
    )
    SELECT x AS numbers FROM fibonacci;
$$ LANGUAGE sql;

SELECT * FROM fnc_fibonacci(20);

SELECT * FROM fnc_fibonacci();

--DROP FUNCTION IF EXISTS fnc_fibonacci(INTEGER);