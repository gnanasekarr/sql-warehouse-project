
-- Loading the data in the bronze table.
set global local_infile =1;
show global variables like 'local_infile';
Use bronze;
-- CRM: Customer Information
Truncate Table crm_cust_info;

Load Data local infile
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
into table crm_cust_info
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;

SELECT *
FROM bronze.crm_cust_info
ORDER BY cst_id DESC
LIMIT 15;
Truncate table crm_prd_info;

load data local infile
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
into table crm_prd_info
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;

SELECT *
FROM bronze.crm_prd_info
LIMIT 15;

-- CRM : sales details 
Truncate table crm_sales_details;

load data local infile
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
into table crm_sales_details
fields terminated by ','
optionally enclosed  by '"'
lines terminated by '\r\n'
ignore 1 lines;

--  ERP : Location Information
Truncate table erp_loc_a101;

load data local infile
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
into table erp_loc_a101
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;


-- ERP: Customer Information
TRUNCATE TABLE erp_cust_az12;

load data local infile
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
into table erp_cust_az12
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;

-- ERP: Product Category Information
TRUNCATE TABLE erp_px_cat_g1v2;

load  DATA LOCAL INFILE
'C:/Users/gnana/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
INTO TABLE erp_px_cat_g1v2
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT 'crm_cust_info' AS table_name, COUNT(*) AS total_records FROM bronze.crm_cust_info
UNION ALL
SELECT 'crm_prd_info', COUNT(*) FROM bronze.crm_prd_info
UNION ALL
SELECT 'crm_sales_details', COUNT(*) FROM bronze.crm_sales_details
UNION ALL
SELECT 'erp_loc_a101', COUNT(*) FROM bronze.erp_loc_a101
UNION ALL
SELECT 'erp_cust_az12', COUNT(*) FROM bronze.erp_cust_az12
UNION ALL
SELECT 'erp_px_cat_g1v2', COUNT(*) FROM bronze.erp_px_cat_g1v2;
