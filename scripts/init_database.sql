/* 
Creating the Schema - bronze,silver and gold.

Warning 
 This script will delete the database DataWarehouse if it is already exists in the MYSQL workbench 
*/

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
--BEGIN
--    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
--    DROP DATABASE DataWarehouse;
--END;
--GO

DROP DATABASE IF EXISTS DataWarehouse;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
