WITH RECURSIVE tour AS (
    SELECT
        point1 AS start_point,
        point1 AS end_point,
        CAST(point1 AS varchar) AS path,
        1 AS city_count,
        0 AS total_cost
    FROM
        nodes
    WHERE
        point1 = 'a'
    UNION
    SELECT
        t.start_point,
        n.point2 AS end_point,
        t.path || ',' || n.point2 AS path,
        t.city_count + 1 AS city_count,
        t.total_cost + n.cost AS total_cost
    FROM
        tour t
        JOIN nodes n ON t.end_point = n.point1
    WHERE
        POSITION(n.point2 IN t.path) = 0
)
SELECT
    t.total_cost + n.cost AS total_cost,
    '{' || t.path || ',' || n.point2 || '}' AS tour
FROM
    tour t
    INNER JOIN nodes n ON t.end_point = n.point1
WHERE
    t.city_count = 4
    AND n.point2 = 'a'
    AND ((t.total_cost + n.cost) = (
            SELECT
                MIN(t.total_cost + n.cost)
            FROM
                tour t
                INNER JOIN nodes n ON t.end_point = n.point1
            WHERE
                t.city_count = 4
                AND n.point2 = 'a')
            OR (t.total_cost + n.cost) = (
                SELECT
                    MAX(t.total_cost + n.cost)
                FROM
                    tour t
                    INNER JOIN nodes n ON t.end_point = n.point1
                WHERE
                    t.city_count = 4
                    AND n.point2 = 'a'))
    ORDER BY
        total_cost,
        tour;

