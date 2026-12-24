use Berka_Banking

SELECT * FROM orders;
select * from trans
select * from disp
select * from district
select * from loan
select * from card
select * from account
select * from client

--How many unique customers, bank accounts, transactions and cards does the bank have?
SELECT
    (SELECT COUNT(DISTINCT order_id)
     FROM dbo.orders) AS TotalOrders,

    (SELECT COUNT(DISTINCT trans_id)
     FROM dbo.trans) AS TotalTransactions,

    (SELECT COUNT(DISTINCT account_id)
     FROM dbo.account) AS TotalAccounts,

    (SELECT COUNT(DISTINCT card_id)
     FROM dbo.card) AS TotalCards;

--What is the total transaction amount?
select sum(amount)as Total_transaction_amount from trans 

--What is the total number of transactions by transaction type (Credit and Withdrawal)?

select count(t.trans_id)as total_trans, t.type from trans t group by t.type

SELECT distinct t.type,COUNT(t.trans_id) OVER (PARTITION BY t.type) AS total_trans FROM dbo.trans t;

--What is the total number of transactions by transaction operation?
select count(t.trans_id)as total_trans, t.operation from trans t group by t.operation

SELECT distinct t.operation,COUNT(t.trans_id) OVER (PARTITION BY t.operation) AS total_trans FROM dbo.trans t;

--What is the total transaction amount for each transaction type (Credit and Withdrawal)?
select sum(t.amount)as Total_amount , t.type from trans t group by t.type

SELECT distinct t.type,sum(t.amount) OVER (PARTITION BY t.type) AS total_trans FROM dbo.trans t;

--What is the total amount of deposits and withdrawals?
select sum(t.amount)as Total_amount , t.operation from trans t group by t.operation

select 
sum(case when t.operation in ('Cash Deposit','Tranfer from Account') then t.amount else 0 end) as Total_Deposit,
sum(case when t.operation in ('Cash Withdrawal','Transfer to Account','Card Withdrawal') then t.amount else 0 end) as Total_Withdraw ,
sum(case when t.operation is NULL then t.amount else 0 end ) as Unknown from trans t

--What is the monthly trend of deposits and withdrawals?
SELECT YEAR(t.date) AS Transaction_Year,MONTH(t.date) AS Transaction_Month,
SUM(CASE WHEN t.operation IN ('Cash Deposit', 'Transfer from Account') or t.operation is null THEN t.amount ELSE 0 END) AS Total_Deposits,
SUM(CASE WHEN t.operation IN ('Cash Withdrawal', 'Transfer to Account', 'Card Withdrawal')THEN t.amount ELSE 0 END) AS Total_Withdrawals

FROM dbo.trans t
GROUP BY YEAR(t.date),MONTH(t.date)
ORDER BY Transaction_Year,Transaction_Month;

--What is the average transaction amount?
select avg(amount)as total_avg_amount from trans

--What is the distribution of loans by loan status?
select count(l.account_id)as total_acc,sum(amount)as total_amount,l.status from loan l group by l.status

--What are the most common transaction purposes?
SELECT
    t.k_symbol,
    COUNT(t.trans_id) AS Total_Transactions
FROM dbo.trans t
GROUP BY t.k_symbol
ORDER BY Total_Transactions DESC;

WITH PurposeCount AS
(
    SELECT
        k_symbol,
        COUNT(trans_id) AS Total_Transactions
    FROM dbo.trans
    GROUP BY k_symbol
)
SELECT
    k_symbol,
    Total_Transactions,
    DENSE_RANK() OVER (
        ORDER BY Total_Transactions DESC
    ) AS Purpose_Rank
FROM PurposeCount;

--Which transaction operations contribute the highest transaction volume?
select sum(t.balance)as bal , t.operation from trans t group by t.operation order by bal desc

select distinct t.operation,sum(t.balance) over (partition by t.operation) as bal from trans t

--What is the total number of orders and their total value by transaction purpose?
select count(distinct t.order_id)as Total_orders ,sum(t.amount)as Total_value, t.k_symbol from orders t group by t.k_symbol


--Customers with multiple accounts