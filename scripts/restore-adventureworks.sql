-- Check if database exists and restore if not
USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'AdventureWorks2022')
BEGIN
    PRINT 'Restoring AdventureWorks2022 database...';
    
    RESTORE DATABASE AdventureWorks2022 
    FROM DISK = '/var/opt/mssql/backup/AdventureWorks2022.bak'
    WITH 
        MOVE 'AdventureWorks2022' TO '/var/opt/mssql/data/AdventureWorks2022.mdf',
        MOVE 'AdventureWorks2022_Log' TO '/var/opt/mssql/data/AdventureWorks2022_Log.ldf',
        REPLACE;
    
    PRINT 'AdventureWorks2022 database restored successfully!';
END
ELSE
BEGIN
    PRINT 'AdventureWorks2022 database already exists, skipping restore.';
END
GO