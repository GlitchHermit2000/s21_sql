-- ДО (enable_seqscan = ON)
SET enable_seqscan TO ON;
EXPLAIN ANALYZE 
    SELECT m.pizza_name, pz.name 
    FROM menu m
    JOIN pizzeria pz ON m.pizzeria_id = pz.id;

-- ПОСЛЕ (enable_seqscan = OFF, используем индексы)
SET enable_seqscan TO OFF;
EXPLAIN ANALYZE
    SELECT m.pizza_name, pz.name 
    FROM menu m
    JOIN pizzeria pz ON m.pizzeria_id = pz.id;