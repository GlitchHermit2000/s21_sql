-- Создание функционального индекса
CREATE INDEX idx_person_name ON person(UPPER(name));

-- ДО (enable_seqscan = ON)
SET enable_seqscan TO ON;
EXPLAIN ANALYZE
    SELECT * FROM person
    WHERE UPPER(name) = 'DENIS';

-- ПОСЛЕ (enable_seqscan = OFF)
SET enable_seqscan TO OFF;
EXPLAIN ANALYZE
    SELECT * FROM person
    WHERE UPPER(name) = 'DENIS';