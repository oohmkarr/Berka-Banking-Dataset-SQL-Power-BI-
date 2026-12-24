use Berka_Banking

SELECT * FROM orders;
select * from trans
select * from disp
select * from district
select * from loan
select * from card
select * from account
select * from client

--Historical payment problem rate
SELECT
    COUNT(*) AS total_loans,

    SUM(CASE
        WHEN status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
        ELSE 0
    END) AS loans_with_payment_problems,

    SUM(CASE
        WHEN status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
        ELSE 0
    END) * 100.0 / COUNT(*) AS payment_problem_rate
FROM dbo.loan;

--Find districts with the highest problem-loan concentration

SELECT
    d.district_id,
    d.district_name,
    COUNT(l.loan_id) AS total_loans,

    SUM(CASE
        WHEN l.status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
        ELSE 0
    END) AS problem_loans,

    SUM(CASE
        WHEN l.status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
        ELSE 0
    END) * 100.0 / COUNT(l.loan_id) AS problem_loan_rate

FROM dbo.loan l
INNER JOIN dbo.account a
    ON l.account_id = a.account_id
INNER JOIN dbo.district d
    ON a.district_id = d.district_id

GROUP BY
    d.district_id,
    d.district_name

ORDER BY problem_loan_rate DESC;

--Rank loan amounts by district
WITH loan_ranking AS
(
    SELECT
        d.district_id,
        d.district_name,
        l.loan_id,
        l.amount AS loan_amount,

        DENSE_RANK() OVER (
            PARTITION BY d.district_id
            ORDER BY l.amount DESC
        ) AS loan_rank

    FROM dbo.loan l
    INNER JOIN dbo.account a
        ON l.account_id = a.account_id
    INNER JOIN dbo.district d
        ON a.district_id = d.district_id
)
SELECT *
FROM loan_ranking
ORDER BY district_id, loan_rank;

--Compare average loan amounts across durations
SELECT
    duration,
    COUNT(loan_id) AS total_loans,
    AVG(CAST(amount AS DECIMAL(18,2))) AS average_loan_amount,
    MIN(amount) AS minimum_loan_amount,
    MAX(amount) AS maximum_loan_amount
FROM dbo.loan
GROUP BY duration
ORDER BY average_loan_amount DESC;

--Calculate monthly loan issuance growth
WITH monthly_loans AS
(
    SELECT
        YEAR(date) AS yearr,
        MONTH(date) AS monthh,
        COUNT(loan_id) AS total_loans_issued,
        SUM(amount) AS total_loan_amount
    FROM dbo.loan
    GROUP BY
        YEAR(date),
        MONTH(date)
),
loan_growth AS
(
    SELECT
        yearr,
        monthh,
        total_loans_issued,
        total_loan_amount,
        LAG(total_loan_amount) OVER (
            ORDER BY yearr, monthh
        ) AS previous_month_amount
    FROM monthly_loans
)
SELECT
    yearr,
    monthh,
    total_loans_issued,
    total_loan_amount,
    previous_month_amount,
    (total_loan_amount - previous_month_amount) * 100.0 /
    NULLIF(previous_month_amount, 0) AS monthly_growth_percentage
FROM loan_growth
ORDER BY yearr, monthh;

--Identify loan durations with unusually high payment problems
WITH duration_analysis AS
(
    SELECT
        duration,
        COUNT(loan_id) AS total_loans,

        SUM(CASE
            WHEN status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
            ELSE 0
        END) AS problem_loans,

        SUM(CASE
            WHEN status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
            ELSE 0
        END) * 100.0 / COUNT(loan_id) AS problem_rate

    FROM dbo.loan
    GROUP BY duration
),
overall_rate AS
(
    SELECT
        COUNT(*) AS total_loans,
        SUM(CASE
            WHEN status IN ('Completed - Payment Problems', 'Running - Payment Problems') THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*) AS overall_problem_rate
    FROM dbo.loan
)
SELECT
    d.duration,
    d.total_loans,
    d.problem_loans,
    d.problem_rate,
    o.overall_problem_rate,
    d.problem_rate - o.overall_problem_rate AS difference_from_overall
FROM duration_analysis d
CROSS JOIN overall_rate o
WHERE d.problem_rate > o.overall_problem_rate
ORDER BY d.problem_rate DESC;