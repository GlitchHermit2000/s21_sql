INSERT INTO currency
VALUES (100, 'EUR', 0.85, '2022-01-01 13:29');

INSERT INTO currency
VALUES (100, 'EUR', 0.79, '2022-01-08 13:29');


-- Для каждой операции ищем ближайший курс в прошлом (t1)
-- и ближайший курс в будущем (t2).
WITH rate_dates AS (
    SELECT
        b.user_id,
        b.money,
        b.currency_id,
        b.updated AS balance_updated,

        -- Ищем самый поздний курс,
        -- который существовал на момент операции или раньше.
        (
            SELECT MAX(c.updated)
            FROM currency AS c
            WHERE c.id = b.currency_id
              AND c.updated <= b.updated
        ) AS t1,

        -- Если прошлого курса нет,
        -- нам понадобится самый ранний курс после операции.
        (
            SELECT MIN(c.updated)
            FROM currency AS c
            WHERE c.id = b.currency_id
              AND c.updated > b.updated
        ) AS t2

    FROM balance AS b

    -- Игнорируем валюты, которых нет в currency.
    WHERE EXISTS (
        SELECT 1
        FROM currency AS c
        WHERE c.id = b.currency_id
    )
)


SELECT
    -- Если пользователь отсутствует или его имя равно NULL,
    -- выводим 'not defined'.
    COALESCE(u.name, 'not defined') AS name,

    -- Аналогично обрабатываем фамилию.
    COALESCE(u.lastname, 'not defined') AS lastname,

    -- Получаем название валюты по currency_id.
    (
        SELECT MAX(c.name)
        FROM currency AS c
        WHERE c.id = rd.currency_id
    ) AS currency_name,

    -- Используем t1, а если его нет, t2.
    -- Затем конвертируем сумму в USD.
    rd.money * (
        SELECT MAX(c.rate_to_usd)
        FROM currency AS c
        WHERE c.id = rd.currency_id
          AND c.updated = COALESCE(rd.t1, rd.t2)
    ) AS currency_in_usd

FROM rate_dates AS rd

-- Сохраняем операции пользователей, которых нет в "user".
LEFT JOIN "user" AS u
    ON u.id = rd.user_id


-- Сортировка по условию.
ORDER BY
    name DESC,
    lastname ASC,
    currency_name ASC;
