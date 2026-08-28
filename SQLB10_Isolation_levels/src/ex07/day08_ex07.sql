-- Session #1
BEGIN;

-- Session #2
BEGIN;

-- Session #1
UPDATE pizzeria SET name = 'Sperm Pizza' WHERE id = 3;

-- Session #2
UPDATE pizzeria SET name = 'Poop Pizza' WHERE id = 5;

-- Session #1
UPDATE pizzeria SET name = 'Cum Pizza' WHERE id = 5;

-- Session #2
UPDATE pizzeria SET name = 'Hoe Pizza' WHERE id = 3;

-- Session #1
COMMIT;

-- Session #2
COMMIT;