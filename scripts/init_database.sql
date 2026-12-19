/* 
Creating the Schema - bronze,silver and gold.

Warning 
 This script will delete the database DataWarehouse if it is already exists in the MYSQL workbench 
*/
drop database if exists DataWarehouse;
create database DataWarehouse;
use DataWarehouse;
create schema bronze;
create schema silver;
create schema gold;
 SHOW  schemas;
