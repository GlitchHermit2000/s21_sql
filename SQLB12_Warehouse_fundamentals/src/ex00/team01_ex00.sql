SELECT
    COALESCE("user".name, 'not defined') AS name,
    COALESCE("user".lastname, 'not defined') AS lastname,
    balance.type AS type,
    SUM(balance.money) AS volume,
    COALESCE(currency.name, 'not defined') AS currency_name,
    MAX(COALESCE(currency.rate_to_usd, 1)) AS last_rate_to_usd,
    SUM(balance.money) * MAX(COALESCE(currency.rate_to_usd, 1)) AS total_volume_in_usd
FROM
    balance
    FULL JOIN "user" ON balance.user_id = "user".id
    LEFT JOIN (
        SELECT
            c.id,
            c.name,
            c.rate_to_usd
        FROM
            currency c
            INNER JOIN (
                SELECT
                    id,
                    MAX(updated) AS max_date
                FROM
                    currency
                GROUP BY
                    id) AS t1 ON c.id = t1.id
                AND c.updated = t1.max_date) AS currency ON balance.currency_id = currency.id
GROUP BY
    COALESCE("user".name, 'not defined'),
    COALESCE("user".lastname, 'not defined'),
    balance.type,
    COALESCE(currency.name, 'not defined')
ORDER BY
    name DESC,
    lastname ASC,
    type ASC;

