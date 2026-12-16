/*
=======================================================================
CRETAE DATABASE and SCHEMA
=======================================================================

About Script:
		This script creates new database 'DataWarehouse' and schemas 'bronze, silver, gold'.
		First it checks if database already exists or not. 
		If exists then it will drop the database and recreate it.

WARNING:
		It will drop the entire database if already exists and 
		delete the data in it permenantly.
		Proceed with caution and ensure you have proper backups before running this script.
*/


-- Check existance of database, then drop If EXISTS

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')             -- Returns 'True' if atleast 1 record exists
BEGIN
		ALTER DATABASE DataWarehouse SET single_user WITH ROLLBACK IMMEDIATE		     -- Connects the database to the single user and undo others unfinished transactions
		DROP DATABASE DataWarehouse													                         -- Drop the database
END;



-- Create database 'DataWarehouse'

GO
CREATE DATABASE DataWarehouse

USE DataWarehouse




-- Create Schemas

GO
CREATE SCHEMA bronze

GO
CREATE SCHEMA silver

GO
CREATE SCHEMA gold
