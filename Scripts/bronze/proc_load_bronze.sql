/* 

===============================================
Stored procedure: Load Bronze layer (Source -> Bronze)
===============================================


Script Purpose:
  This stored procedure loads data into the 'bronze' schema from external CSV files.
  It performs the following actions:
  - Truncates the bronze tables before loading data.
  - Uses the 'COPY' command to load data from csv Files to bronze tables.(BULK INSERT)

  Parameters:
  None.
  This stored procedure does not accept any parameters or return any values.
  Usage Example:
  CALL bronze.load_bronze();

Also this script works with psql(shell), formarly used \copy but that can't be included in stored procedure 
so changed it with copy (provided permssion for the file view and all things).
================================================

*/
CREATE OR REPLACE PROCEDURE bronze.load_bronze()

LANGUAGE plpgsql

AS $$

DECLARE
    start_time       TIMESTAMP;
    end_time         TIMESTAMP;
    total_start_time TIMESTAMP;
    total_end_time   TIMESTAMP;

BEGIN

    -- ========================================
    -- START TOTAL LOADING TIMER
    -- ========================================

    total_start_time := clock_timestamp();

    RAISE NOTICE '========================================';
    RAISE NOTICE 'Starting Bronze Layer Loading';
    RAISE NOTICE '========================================';


    -- ========================================
    -- Loading CRM Tables
    -- ========================================

    RAISE NOTICE '----------------------------------------';
    RAISE NOTICE 'Loading CRM Tables';
    RAISE NOTICE '----------------------------------------';


    -- CRM CUSTOMER INFO

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.crm_cust_info';
    TRUNCATE TABLE bronze.crm_cust_info;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_cust_info';

    COPY bronze.crm_cust_info
    FROM '/Library/PostgreSQL/18/import_data/source_crm/cust_info.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for crm_cust_info: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- CRM PRODUCT INFO

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.crm_prd_info';
    TRUNCATE TABLE bronze.crm_prd_info;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_prd_info';

    COPY bronze.crm_prd_info
    FROM '/Library/PostgreSQL/18/import_data/source_crm/prd_info.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for crm_prd_info: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- CRM SALES DETAILS

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.crm_sales_details';
    TRUNCATE TABLE bronze.crm_sales_details;

    RAISE NOTICE '>> Inserting Data Into: bronze.crm_sales_details';

    COPY bronze.crm_sales_details
    FROM '/Library/PostgreSQL/18/import_data/source_crm/sales_details.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for crm_sales_details: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- ========================================
    -- Loading ERP Tables
    -- ========================================

    RAISE NOTICE '----------------------------------------';
    RAISE NOTICE 'Loading ERP Tables';
    RAISE NOTICE '----------------------------------------';


    -- ERP CUSTOMER AZ12

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.erp_cust_az12';
    TRUNCATE TABLE bronze.erp_cust_az12;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_cust_az12';

    COPY bronze.erp_cust_az12
    FROM '/Library/PostgreSQL/18/import_data/source_erp/CUST_AZ12.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for erp_cust_az12: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- ERP LOCATION A101

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.erp_loc_a101';
    TRUNCATE TABLE bronze.erp_loc_a101;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_loc_a101';

    COPY bronze.erp_loc_a101
    FROM '/Library/PostgreSQL/18/import_data/source_erp/LOC_A101.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for erp_loc_a101: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- ERP PRODUCT CATEGORY

    start_time := clock_timestamp();

    RAISE NOTICE '>> Truncating Table: bronze.erp_px_cat_g1v2';
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    RAISE NOTICE '>> Inserting Data Into: bronze.erp_px_cat_g1v2';

    COPY bronze.erp_px_cat_g1v2
    FROM '/Library/PostgreSQL/18/import_data/source_erp/PX_CAT_G1V2.csv'
    WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

    end_time := clock_timestamp();

    RAISE NOTICE '>> Loading Time for erp_px_cat_g1v2: % seconds',
        ROUND(EXTRACT(EPOCH FROM (end_time - start_time))::NUMERIC, 3);

    RAISE NOTICE '----------------------------------------';


    -- ========================================
    -- TOTAL BRONZE LOADING TIME
    -- ========================================

    total_end_time := clock_timestamp();

    RAISE NOTICE '========================================';
    RAISE NOTICE 'Bronze Layer Loading Completed';
    RAISE NOTICE 'Total Bronze Layer Loading Time: % seconds',
        ROUND(EXTRACT(EPOCH FROM (total_end_time - total_start_time))::NUMERIC, 3);
    RAISE NOTICE '========================================';


EXCEPTION
    WHEN OTHERS THEN

        RAISE NOTICE '========================================';
        RAISE NOTICE 'ERROR OCCURRED DURING BRONZE LOADING';
        RAISE NOTICE 'Error Message: %', SQLERRM;
        RAISE NOTICE 'Error Code: %', SQLSTATE;
        RAISE NOTICE '========================================';

        RAISE;

END;

$$;
