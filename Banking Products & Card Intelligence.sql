use Berka_Banking

SELECT * FROM orders;
select * from trans
select * from disp
select * from district
select * from loan
select * from card
select * from account
select * from client

--Find customers with multiple cards

SELECT
    cl.client_id,
    COUNT(DISTINCT c.card_id) AS total_cards
FROM dbo.client cl
JOIN dbo.disp d
    ON cl.client_id = d.client_id
JOIN dbo.card c
    ON d.disp_id = c.disp_id
GROUP BY cl.client_id
HAVING COUNT(DISTINCT c.card_id) > 1
ORDER BY total_cards DESC;

--Calculate card-category percentages
SELECT
    type AS card_category,
    COUNT(card_id) AS total_cards,
    COUNT(card_id) * 100.0 /
        SUM(COUNT(card_id)) OVER () AS percentage_contribution
FROM dbo.card
GROUP BY type
ORDER BY percentage_contribution DESC;

--Rank districts by card issuance
WITH district_cards AS
(
    SELECT
        d.district_id,
        d.district_name,
        COUNT(DISTINCT c.card_id) AS total_cards
    FROM dbo.card c
    INNER JOIN dbo.disp dp
        ON c.disp_id = dp.disp_id
    INNER JOIN dbo.account a
        ON dp.account_id = a.account_id
    INNER JOIN dbo.district d
        ON a.district_id = d.district_id
    GROUP BY
        d.district_id,
        d.district_name
),
card_ranking AS
(
    SELECT
        district_id,
        district_name,
        total_cards,
        DENSE_RANK() OVER (
            ORDER BY total_cards DESC
        ) AS card_rank
    FROM district_cards
)
SELECT *
FROM card_ranking
ORDER BY card_rank, district_name;

--Find customers with accounts but no cards
SELECT
    cl.client_id
FROM dbo.client cl
WHERE EXISTS
(
    SELECT 1
    FROM dbo.disp d
    WHERE d.client_id = cl.client_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM dbo.disp d
    INNER JOIN dbo.card c
        ON c.disp_id = d.disp_id
    WHERE d.client_id = cl.client_id
);

--Analyze card issuance trends using window functions
WITH monthly_cards AS
(
    SELECT
        YEAR(issued) AS yearr,
        MONTH(issued) AS monthh,
        COUNT(card_id) AS cards_issued
    FROM dbo.card
    GROUP BY
        YEAR(issued),
        MONTH(issued)
),
card_trends AS
(
    SELECT
        yearr,
        monthh,
        cards_issued,

        LAG(cards_issued) OVER (
            ORDER BY yearr, monthh
        ) AS previous_month_cards,

        SUM(cards_issued) OVER (
            ORDER BY yearr, monthh
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_cards,

        AVG(CAST(cards_issued AS DECIMAL(18,2))) OVER (
            ORDER BY yearr, monthh
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS rolling_3_month_avg

    FROM monthly_cards
)
SELECT
    yearr,
    monthh,
    cards_issued,
    previous_month_cards,
    cards_issued - previous_month_cards AS monthly_change,
    (cards_issued - previous_month_cards) * 100.0 /
        NULLIF(previous_month_cards, 0) AS growth_percentage,
    cumulative_cards,
    rolling_3_month_avg
FROM card_trends
ORDER BY yearr, monthh;

--Compare card ownership across account ownership types
SELECT
    dp.type AS account_ownership_type,
    COUNT(DISTINCT dp.disp_id) AS total_dispositions,
    COUNT(DISTINCT c.card_id) AS total_cards,
    COUNT(DISTINCT CASE
        WHEN c.card_id IS NOT NULL THEN dp.disp_id
    END) AS dispositions_with_cards,
    COUNT(DISTINCT CASE
        WHEN c.card_id IS NULL THEN dp.disp_id
    END) AS dispositions_without_cards,
    COUNT(DISTINCT c.card_id) * 100.0 /
        NULLIF(COUNT(DISTINCT dp.disp_id), 0) AS card_issuance_rate
FROM dbo.disp dp
LEFT JOIN dbo.card c
    ON dp.disp_id = c.disp_id
GROUP BY dp.type
ORDER BY card_issuance_rate DESC;
