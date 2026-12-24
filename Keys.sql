USE Berka_Banking;
GO

ALTER TABLE dbo.client
ADD CONSTRAINT PK_client PRIMARY KEY (client_id);
GO

ALTER TABLE dbo.district
ADD CONSTRAINT PK_district PRIMARY KEY (district_id);
GO

ALTER TABLE dbo.account
ADD CONSTRAINT PK_account PRIMARY KEY (account_id);
GO

ALTER TABLE dbo.disp
ADD CONSTRAINT PK_disp PRIMARY KEY (disp_id);
GO

ALTER TABLE dbo.trans
ADD CONSTRAINT PK_trans PRIMARY KEY (trans_id);
GO

ALTER TABLE dbo.loan
ADD CONSTRAINT PK_loan PRIMARY KEY (loan_id);
GO

ALTER TABLE dbo.[order]
ADD CONSTRAINT PK_order PRIMARY KEY (order_id);
GO

ALTER TABLE dbo.card
ADD CONSTRAINT PK_card PRIMARY KEY (card_id);
GO


USE Berka_Banking;
GO

-- 1. Client → District
ALTER TABLE dbo.client
ADD CONSTRAINT FK_client_district
FOREIGN KEY (district_id)
REFERENCES dbo.district(district_id);
GO

-- 2. Account → District
ALTER TABLE dbo.account
ADD CONSTRAINT FK_account_district
FOREIGN KEY (district_id)
REFERENCES dbo.district(district_id);
GO

-- 3. Disposition → Client
ALTER TABLE dbo.disp
ADD CONSTRAINT FK_disp_client
FOREIGN KEY (client_id)
REFERENCES dbo.client(client_id);
GO

-- 4. Disposition → Account
ALTER TABLE dbo.disp
ADD CONSTRAINT FK_disp_account
FOREIGN KEY (account_id)
REFERENCES dbo.account(account_id);
GO

-- 5. Transaction → Account
ALTER TABLE dbo.trans
ADD CONSTRAINT FK_trans_account
FOREIGN KEY (account_id)
REFERENCES dbo.account(account_id);
GO

-- 6. Loan → Account
ALTER TABLE dbo.loan
ADD CONSTRAINT FK_loan_account
FOREIGN KEY (account_id)
REFERENCES dbo.account(account_id);
GO

-- 7. Order → Account
ALTER TABLE dbo.[order]
ADD CONSTRAINT FK_order_account
FOREIGN KEY (account_id)
REFERENCES dbo.account(account_id);
GO

-- 8. Card → Disposition
ALTER TABLE dbo.card
ADD CONSTRAINT FK_card_disp
FOREIGN KEY (disp_id)
REFERENCES dbo.disp(disp_id);
GO

SELECT
    t.name AS TableName,
    CASE
        WHEN i.name IS NULL THEN 'Missing Primary Key'
        ELSE 'Primary Key Exists'
    END AS PK_Status
FROM sys.tables t
LEFT JOIN sys.indexes i
    ON t.object_id = i.object_id
    AND i.is_primary_key = 1
WHERE t.schema_id = SCHEMA_ID('dbo')
ORDER BY t.name;

USE Berka_Banking;
GO

SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS ForeignKeyColumn,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS PrimaryKeyColumn
FROM sys.foreign_keys fk
JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
ORDER BY ChildTable;

USE Berka_Banking;
GO

SELECT 'client' AS TableName, COUNT(*) AS TotalRows FROM dbo.client
UNION ALL
SELECT 'district', COUNT(*) FROM dbo.district
UNION ALL
SELECT 'account', COUNT(*) FROM dbo.account
UNION ALL
SELECT 'disp', COUNT(*) FROM dbo.disp
UNION ALL
SELECT 'trans', COUNT(*) FROM dbo.trans
UNION ALL
SELECT 'loan', COUNT(*) FROM dbo.loan
UNION ALL
SELECT 'order', COUNT(*) FROM orders
UNION ALL
SELECT 'card', COUNT(*) FROM dbo.card;

EXEC sp_rename 'dbo.[order]', 'orders';
GO