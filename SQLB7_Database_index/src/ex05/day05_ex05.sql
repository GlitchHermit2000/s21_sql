-- Создание частично уникального индекса
CREATE UNIQUE INDEX IF NOT EXISTS idx_person_order_order_date 
ON person_order(person_id, menu_id) 
WHERE order_date = '2022-01-01';

-- ДО (enable_seqscan = ON)
SET enable_seqscan TO ON;
EXPLAIN ANALYZE
    SELECT person_id, menu_id
    FROM person_order
    WHERE order_date = '2022-01-01';

-- ПОСЛЕ (enable_seqscan = OFF)
SET enable_seqscan TO OFF;
EXPLAIN ANALYZE
    SELECT person_id, menu_id
    FROM person_order
    WHERE order_date = '2022-01-01';