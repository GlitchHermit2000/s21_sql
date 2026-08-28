SELECT 
    m1.pizza_name,
    pz1.name AS pizzeria_name_1,
    pz2.name AS pizzeria_name_2,
    m1.price
FROM menu m1
JOIN menu m2 ON m1.price = m2.price
JOIN pizzeria pz1 ON m1.pizzeria_id = pz1.id
JOIN pizzeria pz2 ON m2.pizzeria_id = pz2.id
WHERE m1.id > m2.id
    AND pz1.name <> pz2.name
ORDER BY m1.pizza_name;