-- Web app (App Service managed identity): data access only
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'TenisuWebApp')
    CREATE USER [TenisuWebApp] FROM EXTERNAL PROVIDER;

ALTER ROLE db_datareader ADD MEMBER [TenisuWebApp];
ALTER ROLE db_datawriter ADD MEMBER [TenisuWebApp];

-- Pipeline (service connection identity): runs the migration bundle
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'WombatTheGrey-Tenisu-2c462c50-c1e1-4c56-9275-45454da90011')
    CREATE USER [WombatTheGrey-Tenisu-2c462c50-c1e1-4c56-9275-45454da90011] FROM EXTERNAL PROVIDER;

ALTER ROLE db_ddladmin   ADD MEMBER [WombatTheGrey-Tenisu-2c462c50-c1e1-4c56-9275-45454da90011];
ALTER ROLE db_datareader ADD MEMBER [WombatTheGrey-Tenisu-2c462c50-c1e1-4c56-9275-45454da90011];
ALTER ROLE db_datawriter ADD MEMBER [WombatTheGrey-Tenisu-2c462c50-c1e1-4c56-9275-45454da90011];
