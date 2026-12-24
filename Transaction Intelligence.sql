use Berka_Banking

SELECT * FROM orders;
select * from trans
select * from disp
select * from district
select * from loan
select * from card
select * from account
select * from client

--Find the top 10 most active accounts
select top 10 t.account_id,count(t.trans_id)as total_transaction from trans t group by t.account_id order by total_transaction desc

SELECT TOP 10
    t.account_id,
    MAX(t.date) AS last_transaction_date,
    DATEDIFF(
        DAY,
        MAX(t.date),
        (SELECT MAX(date) FROM dbo.trans)
    ) AS days_since_last_transaction
FROM dbo.trans t
GROUP BY t.account_id
ORDER BY last_transaction_date DESC;

--Calculate cumulative transaction amounts
select t.trans_id , sum(t.amount)total_transaction from trans t  group by t.trans_id order by total_transaction desc

select t.trans_id, t.account_id ,t.amount,t.date,sum(t.amount)over(partition by t.account_id order by t.date,t.trans_id rows between unbounded preceding and current row) as cum_trans_amt from trans t order by t.account_id, t.date, t.trans_id,t.amount

--find accounts whose transaction amount is greater than their account's average transaction amount.
with acc  as 
(select a.account_id,a.trans_id,avg(a.amount)avg_spent from trans a group by a.trans_id,a.account_id)
select t.account_id,t.trans_id ,t.amount ,round(a.avg_spent,2)as avg_trans_amt from trans t join acc a on a.account_id =t.account_id where t.amount>a.avg_spent order by t.amount desc
SELECT
    t.account_id,
    t.trans_id,
    t.amount,
    AVG(t.amount) OVER (
        PARTITION BY t.account_id
    ) AS avg_transaction_amount
FROM dbo.trans t
WHERE t.amount > (
    SELECT AVG(t2.amount)
    FROM dbo.trans t2
    WHERE t2.account_id = t.account_id
);

--Find the second-highest transaction for each account
select account_id, trans_id,dns_rank,amount from(select t.account_id,t.trans_id,t.amount , dense_RANK() over (partition by t.account_id order by t.amount desc)as dns_rank from trans t)as t where dns_rank = 2

--Identify accounts with no recent transactions
SELECT
    account_id,
    MAX(date) AS last_transaction_date,
    DATEDIFF(
        DAY,
        MAX(date),
        (SELECT MAX(date) FROM dbo.trans)
    ) AS inactive_days
FROM dbo.trans
GROUP BY account_id
HAVING DATEDIFF(
    DAY,
    MAX(date),
    (SELECT MAX(date) FROM dbo.trans)
) > 180
ORDER BY inactive_days DESC;

--Calculate rolling 3-month transaction averages

with monthly_trans as
(select year(t.date) as yr,month(t.date) as mnt, sum(t.amount)total_amt from trans t group by year(t.date),month(t.date) ),
rolling_avg as 
(select yr,mnt,total_amt,avg(cast(total_amt as decimal(18,2)))over (order by yr,mnt rows between 2 preceding and current row) as rolling_avg3 from monthly_trans)
select yr,mnt,rolling_avg3,total_amt from rolling_avg

--Find the month-over-month percentage change in total transaction amount.
WITH month_year AS
(
    SELECT
        YEAR(t.date) AS yearr,
        MONTH(t.date) AS monthh,
        SUM(t.amount) AS total_amount
    FROM dbo.trans t
    GROUP BY YEAR(t.date), MONTH(t.date)
),
mom AS
(
    SELECT
        yearr,
        monthh,
        total_amount,
        LAG(total_amount) OVER (
            ORDER BY yearr, monthh
        ) AS prev_month
    FROM month_year
)
SELECT
    yearr,
    monthh,
    total_amount,
    prev_month,
    (total_amount - prev_month) * 100.0 /
    NULLIF(prev_month, 0) AS mom_percentage_change
FROM mom
ORDER BY yearr, monthh;

--Find the top 3 accounts with the highest month-over-month growth in transaction amount.
 with datee as 
 (select year(date)yearr,month(date)monthh,sum(amount) as monthly,account_id from trans ),
 mom as
 (select yearr,monthh,amount,account_id,lag(monthly)over(order by yearr,monthh as prev_month from datee),
 top3 as 
 (select yearr,monthh,amount,DENSE_RANK()over(partition by account_id order by prev_month desc)as dns_rank)
 select * from top3 where dns_rank <=3

 WITH monthly AS
(
    SELECT
        account_id,
        YEAR(date) AS yearr,
        MONTH(date) AS monthh,
        SUM(amount) AS total_amount
    FROM dbo.trans
    GROUP BY
        account_id,
        YEAR(date),
        MONTH(date)
),
mom AS
(
    SELECT
        account_id,
        yearr,
        monthh,
        total_amount,
        LAG(total_amount) OVER (
            PARTITION BY account_id
            ORDER BY yearr, monthh
        ) AS prev_month
    FROM monthly
),
growth AS
(
    SELECT
        account_id,
        yearr,
        monthh,
        total_amount,
        prev_month,
        (total_amount - prev_month) * 100.0 /
        NULLIF(prev_month, 0) AS growth_percentage
    FROM mom
    WHERE prev_month IS NOT NULL
),
top3 AS
(
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY growth_percentage DESC
        ) AS dns_rank
    FROM growth
)
SELECT *
FROM top3
WHERE dns_rank <= 3
ORDER BY dns_rank;