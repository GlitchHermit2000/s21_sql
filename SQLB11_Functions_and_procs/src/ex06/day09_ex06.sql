CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(IN pperson CHARACTER VARYING DEFAULT 'Dmitriy', IN pprice NUMERIC DEFAULT 500, IN pdate DATE DEFAULT '2022-01-08')
RETURNS TABLE (pizzeria_name CHARACTER VARYING) AS $$
BEGIN
    RETURN QUERY 
        SELECT pz.name
        FROM person p
        INNER JOIN person_visits pv ON p.id = pv.person_id
        INNER JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        INNER JOIN menu m ON pz.id = m.pizzeria_id
        WHERE p.name = pperson 
        AND pv.visit_date = pdate 
        AND m.price < pprice;
END;
$$ LANGUAGE plpgsql;



SELECT *  
FROM fnc_person_visits_and_eats_on_date(pprice := 800);

SELECT *  
FROM fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');

--DROP FUNCTION IF EXISTS fnc_person_visits_and_eats_on_date(CHARACTER VARYING, NUMERIC, DATE);