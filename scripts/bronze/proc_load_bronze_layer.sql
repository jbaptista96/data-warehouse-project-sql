/*
===============================================================================
Stored Procedure: Load Bronze Layer
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.
	- It does not take any parameter.

Important Note:
    The BULK INSERT paths point to 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT 'LOADING BRONZE LAYER...';
		PRINT '';
		-- Customer Relationship Management
		PRINT 'LOADING CRM TABLES...';
		PRINT '';

		PRINT '==================';
		PRINT 'LOADING CUSTOMER INFORMATION...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[crm_cust_info];
		BULK INSERT [bronze].[crm_cust_info]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\CRM\cust_info.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '';

		PRINT 'LOADING PRODUCT INFORMATION...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[crm_prd_info];
		BULK INSERT [bronze].[crm_prd_info]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\CRM\prd_info.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '';

		PRINT 'LOADING SALES DETAILS...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[crm_sales_details];
		BULK INSERT [bronze].[crm_sales_details]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\CRM\sales_details.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '==================';
		PRINT '';
		PRINT '';

		-- Enterprise Resource Planning
		PRINT 'LOADING ERP TABLES...';
		PRINT '';

		PRINT '==================';
		PRINT 'LOADING CUST_AZ12...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[erp_cust_az12];
		BULK INSERT [bronze].[erp_cust_az12]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\ERP\CUST_AZ12.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '';

		PRINT 'LOADING LOC_A101...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[erp_loc_a101];
		BULK INSERT [bronze].[erp_loc_a101]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\ERP\LOC_A101.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '';

		PRINT 'LOADING PX_CAT_G1V2...';
		SET @start_time = GETDATE();
		TRUNCATE TABLE [bronze].[erp_px_cat_g1v2];
		BULK INSERT [bronze].[erp_px_cat_g1v2]
		FROM 'C:\Users\joels\OneDrive\Documentos\GitHub\data-warehouse-project-sql\datasets\ERP\PX_CAT_G1V2.csv'
		WITH (
				FIRSTROW = 2,
				FIELDTERMINATOR = ',',
				TABLOCK
		);
		SET @end_time = GETDATE();
        PRINT 'Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '==================';
		PRINT '';
		SET @batch_end_time = GETDATE();
		PRINT '==================';
		PRINT 'Loading Bronze Layer is now Completed';
		PRINT 'Total Load Duration took ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '==================';
	END TRY
	BEGIN CATCH
		PRINT '';
		PRINT 'ERROR OCCURRED DURING THE LOADING BRONZE LAYER';
		PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: '  + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: '   + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT 'Error Line: '    + CAST(ERROR_LINE() AS NVARCHAR);
		PRINT '';
	END CATCH
END

EXEC bronze.load_bronze