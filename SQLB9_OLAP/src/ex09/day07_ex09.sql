SELECT
    address,
    ROUND(CAST(MAX(age) AS NUMERIC) - CAST(MIN(age) AS NUMERIC) / CAST(MAX(age) AS NUMERIC), 2) AS formula,
    CAST(ROUND(AVG(age), 2) AS REAL) AS average,
    CASE WHEN ROUND(CAST(MAX(age) AS NUMERIC) - CAST(MIN(age) AS NUMERIC) / CAST(MAX(age) AS NUMERIC), 2) > CAST(ROUND(AVG(age), 2) AS REAL) THEN
        'true'
    ELSE
        'false'
    END AS comparison
FROM
    person
GROUP BY
    address
ORDER BY
    address;