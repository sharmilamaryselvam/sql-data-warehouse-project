/*
==================================================================
Strored Procedure : Bronze Layer
==================================================================

About Script:
		This script create or alter stored procedure to loads data from external CSV files into Bronze schema.
		First it will truncate tables to avoid insertion of same data again and again.
		Then uses "BULK INSERT" to load every data in single operation.

Parameters:
		No Need to pass any parameters.

To Execute:
		EXEC bronze.load_bronze

Note:
		Data is loading from the path 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\'.
		Change according to the correct path.

*/



CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

	BEGIN TRY

		DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;



		SET @batch_start_time = GETDATE();

		PRINT '======================================================';
		PRINT 'Loading the tables for Bronze Layer'
		PRINT '======================================================';


		PRINT '------------------------------------------------------';
		PRINT 'CRM Tables'
		PRINT '------------------------------------------------------';


		SET @start_time = GETDATE();
		PRINT '** Truncating the table: crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;


		PRINT '** Inserting into the table: crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration (crm_cust_info): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';



		SET @start_time = GETDATE();
		PRINT '** Truncating the table: crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;


		PRINT '** Inserting into the table: crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration (crm_prd_info): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';



		SET @start_time = GETDATE();
		PRINT '** Truncating the table: crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;


		PRINT '** Inserting into the table: crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration (crm_sales_details): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';





		PRINT '------------------------------------------------------';
		PRINT 'ERP Tables'
		PRINT '------------------------------------------------------';


		SET @start_time = GETDATE();
		PRINT '** Truncating the table: erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;


		PRINT '** Inserting into the table: erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration (erp_cust_az12): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';



		SET @start_time = GETDATE();
		PRINT '** Truncating the table: erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;


		PRINT '** Inserting into the table: erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration (erp_loc_a101): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';



		SET @start_time = GETDATE();
		PRINT '** Truncating the table: erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;


		PRINT '** Inserting into the table: erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'D:\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE()
		PRINT '>> Load Duration (erp_px_cat_g1v2): ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';



		SET @batch_end_time = GETDATE()
		PRINT '=================================================';
		PRINT 'Bronze Layer tables Loading Completed';
		PRINT '  - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time)AS NVARCHAR) + ' seconds';
		PRINT '=================================================';

	END TRY

	BEGIN CATCH
		PRINT '=================================================';
		PRINT 'Error while loading Bronze layer';
		PRINT '=================================================';

		print 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST (ERROR_STATE() AS NVARCHAR);
	END CATCH;



END;


