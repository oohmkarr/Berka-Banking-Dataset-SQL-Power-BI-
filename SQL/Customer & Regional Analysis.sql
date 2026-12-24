use Berka_Banking

SELECT * FROM orders;
select * from trans
select * from disp
select * from district
select * from loan
select * from card
select * from account
select * from client

--How many customers belong to each district?
select count(distinct c.client_id)as Total_unique_customers , d.district_name from district d join client c on c.district_id = d.district_id group by d.district_name

--How many customers belong to each region?
select count(distinct c.client_id)as Total_unique_customers , d.region from district d join client c on c.district_id = d.district_id group by d.region

--What are the top 10 districts by customer count?
select top 10 count(distinct c.client_id)as Total_unique_customers , d.district_name from district d join client c on c.district_id = d.district_id group by d.district_name order by Total_unique_customers desc

--How many customers have bank accounts?
SELECT COUNT(*) AS Customers_With_Accounts
FROM dbo.client c
WHERE EXISTS (
    SELECT 1
    FROM dbo.disp d
    WHERE d.client_id = c.client_id
);

--How many bank accounts does each district have?
select count(distinct a.account_id)as Total_account , d.district_name from account a join district d on a.district_id=d.district_id group by d.district_name

--What is the distribution of account ownership types?
SELECT
    type AS Account_Ownership_Type,
    COUNT(DISTINCT account_id) AS Total_Accounts
FROM dbo.disp
GROUP BY type
ORDER BY Total_Accounts DESC;

--What is the average urbanization ratio across districts?
SELECT ROUND(AVG(urban_ratio), 2) AS Average_Urbanization_Ratio,district_name FROM dbo.district group by district_name

--Which districts have the highest urbanization ratio?
SELECT  top 10 ROUND(AVG(urban_ratio), 2) AS Average_Urbanization_Ratio,district_name FROM dbo.district group by district_name order by Average_Urbanization_Ratio desc

--Top districts by customer count
select d.district_name ,count(distinct c.client_id)as total_customers from district d join client c on d.district_id =c.district_id group by d.district_name

--Customers with multiple accounts
SELECT
    c.client_id,
    COUNT(d.account_id) AS total_accounts
FROM dbo.client c
INNER JOIN dbo.disp d
    ON c.client_id = d.client_id
GROUP BY c.client_id
HAVING COUNT(DISTINCT d.account_id) > 1
ORDER BY total_accounts DESC;

--Rank districts by urbanization ratio
select d.district_name , DENSE_RANK() over (order by d.urban_ratio desc) as urban_ration from district d 

--How would you display only the top 5 most urbanized districts using your ranking query?
with ranks as  
(select d.district_name , DENSE_RANK() over (order by d.urban_ratio desc) as urban_rank from district d)
select district_name ,urban_rank from ranks where urban_rank <=5

--Compare customer distribution with regional averages

WITH district_customers AS (
    SELECT
        d.district_id,
        d.district_name,
        d.region,
        COUNT(DISTINCT c.client_id) AS total_customers
    FROM dbo.district d
    LEFT JOIN dbo.client c
        ON d.district_id = c.district_id
    GROUP BY
        d.district_id,
        d.district_name,
        d.region
)
SELECT
    district_name,
    region,
    total_customers,
    ROUND(
        AVG(CAST(total_customers AS DECIMAL(10,2)))
        OVER (PARTITION BY region), 2
    ) AS regional_avg_customers,
    total_customers -
        AVG(CAST(total_customers AS DECIMAL(10,2)))
        OVER (PARTITION BY region) AS difference_from_average
FROM district_customers
ORDER BY region, total_customers DESC;

--Identify districts with high salaries but low customer counts

WITH district_data AS (
    SELECT
        d.district_id,
        d.district_name,
        d.average_salary,
        COUNT(DISTINCT c.client_id) AS total_customers
    FROM dbo.district d
    LEFT JOIN dbo.client c
        ON d.district_id = c.district_id
    GROUP BY
        d.district_id,
        d.district_name,
        d.average_salary
)
SELECT *
FROM district_data
WHERE average_salary > (
    SELECT AVG(average_salary)
    FROM dbo.district
)
AND total_customers < (
    SELECT AVG(total_customers * 1.0)
    FROM district_data
);

--Calculate each region's percentage contribution to total customers
with pct as 
(select d.region , count(c.client_id)as total_customer from district d join client c on c.district_id=d.district_id group by d.region)
select region ,total_customer ,round(total_customer*100/sum(total_customer) over(),2)as percents from pct

