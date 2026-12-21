  /*
  PURPOSE: This script show how the data is loaded into the table with csv as an external file 
  It performs Truncate and BULK INSERT
  */
  
  USE DataWarehouse;  
    GO
  CREATE OR ALTER PROCEDURE bronze.load_bronze as
  BEGIN
  DECLARE @start_time DATETIME, @end_time DATETIME,@batch_start_time DATETIME,@batch_end_time DATETIME;

  BEGIN TRY
  set @batch_start_time=GETDATE();
          PRINT '>> Truncating Table: bronze.crm_cust_info';
  TRUNCATE TABLE bronze.crm_cust_info;
        PRINT '>> Inserting Data Into: bronze.crm_cust_info';
BULK INSERT bronze.crm_cust_info
from 'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
with(
FIRSTROW=2,
FIELDTERMINATOR=',',
TABLOCK);
END TRY
BEGIN CATCH
PRINT 'ERROR MESSAGE'+ERROR_MESSAGE();
PRINT 'ERROR NUMBER' + CAST(ERROR_NUMBER() AS NVARCHAR);
PRINT 'ERROR STATE'+CAST(ERROR_STATE() AS NVARCHAR);
END CATCH
END
EXEC bronze.load_bronze;
select count(*) from bronze.crm_cust_info;
--TO CHECK WHETHER THE PROCEDURE IS CREATED OR NOT
SELECT *
FROM sys.procedures
WHERE name = 'load_bronze';

SELECT *
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'bronze'
AND TABLE_NAME = 'crm_cust_info';
