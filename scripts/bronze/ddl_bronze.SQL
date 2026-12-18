use master ;
create database DataWarehouse ;
use DataWarehouse ;

go
create schema bronze ;
go
create schema silver;
go
create schema gold ;
go





























CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
);


CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);


CREATE TABLE bronze.erp_loc_a101 (
    cid    NVARCHAR(50),
    cntry  NVARCHAR(50)
);

CREATE TABLE bronze.erp_cust_az12 (
    cid    NVARCHAR(50),
    bdate  DATE,
    gen    NVARCHAR(50)
);




CREATE TABLE bronze.erp_px_cat_g1v2 (
    id           NVARCHAR(50),
    cat          NVARCHAR(50),
    subcat       NVARCHAR(50),
    maintenance  NVARCHAR(50)
);


bulk insert bronze.crm_cust_info 
from 'C:\Users\KashyapP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
with (
firstrow=2 ,
fieldterminator=',' ,
tablock
)

DROP TABLE IF EXISTS bronze.crm_cust_info;

CREATE TABLE bronze.crm_cust_info (
    cst_id INT,
    cst_key NVARCHAR(50),
    cst_firstname NVARCHAR(50),
    cst_lastname NVARCHAR(50),
    cst_marital_status NVARCHAR(50),
    cst_gndr NVARCHAR(50),
    cst_create_date DATE
);


bulk insert bronze.crm_sales_details 
from 'C:\Users\KashyapP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv' 
with (
firstrow = 2,
fieldterminator  = ',',
tablock
)


bulk insert bronze.crm_prd_info 
from 'C:\Users\KashyapP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
with(
firstrow=2,
fieldterminator = ',',
tablock
) 


select * from bronze.crm_prd_info 
select * from bronze.crm_sales_details 
select * from  bronze.crm_cust_info 

bulk insert bronze.erp_cust_az12 
from 'C:\Users\KashyapP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv'
with(
firstrow = 2,
fieldterminator=',',
tablock
)

truncate table bronze.erp_loc_a101   ;


Declare @StartTime DATETIME;
Declare @EndTime DATETIME ;

begin  try 

SET @STartTime=GETDATE();
  PRINT 'Bulk Insert Started';
    PRINT 'Start Time: ' + CONVERT(VARCHAR(30), @StartTime, 121);


bulk insert bronze.erp_loc_a101 
from 'C:\Users\KashyapP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv'
with(
firstrow = 2,
fieldterminator = ',',
tablock
) ;
set @EndTime = GETDATE()
 PRINT 'Bulk Insert Completed Successfully';
    PRINT 'End Time: ' + CONVERT(VARCHAR(30), @EndTime, 121);

    PRINT 'Total Duration (Seconds): '
        + CAST(DATEDIFF(SECOND, @StartTime, @EndTime) AS VARCHAR(20));

end try 
begin catch 
  PRINT 'Error occurred while loading data';

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE() AS ErrorLine,
        ERROR_PROCEDURE() AS ErrorProcedure;

END CATCH;



