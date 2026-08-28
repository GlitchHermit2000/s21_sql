-- Создание многоколоночного индекса
CREATE INDEX IF NOT EXISTS idx_person_order_multi 
ON person_order(person_id, menu_id, order_date);

-- ДО (enable_seqscan = ON)
SET enable_seqscan TO ON;
EXPLAIN ANALYZE
    SELECT person_id, menu_id, order_date
    FROM person_order
    WHERE person_id = 8 AND menu_id = 1;

-- ПОСЛЕ (enable_seqscan = OFF, ожидаем Index Only Scan)
SET enable_seqscan TO OFF;  
EXPLAIN ANALYZE
    SELECT person_id, menu_id, order_date
    FROM person_order
    WHERE person_id = 8 AND menu_id = 1;