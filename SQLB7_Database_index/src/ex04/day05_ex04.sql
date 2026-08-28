-- Создание уникального индекса
CREATE UNIQUE INDEX IF NOT EXISTS idx_menu_unique 
ON menu(pizzeria_id, pizza_name);

-- ДО (enable_seqscan = ON)
SET enable_seqscan TO ON;
EXPLAIN ANALYZE
    SELECT pizzeria_id, pizza_name 
    FROM menu
    WHERE pizza_name = 'cheese pizza' AND pizzeria_id = 1;

-- ПОСЛЕ (enable_seqscan = OFF)
SET enable_seqscan TO OFF;
EXPLAIN ANALYZE
    SELECT pizzeria_id, pizza_name 
    FROM menu
    WHERE pizza_name = 'cheese pizza' AND pizzeria_id = 1;