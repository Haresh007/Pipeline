-- create master key encryption by password = 'Narayanas@1'

create database scoped CREDENTIAL cred_haresh 
with 
IDENTITY = 'Managed Identity'


create EXTERNAL data SOURCE source_silver
WITH
(
    LOCATION = 'https://azureprojectsa.blob.core.windows.net/silver',
    CREDENTIAL = cred_haresh
)

create EXTERNAL data SOURCE source_gold
WITH
(
    LOCATION = 'https://azureprojectsa.blob.core.windows.net/gold',
    CREDENTIAL = cred_haresh
)

create EXTERNAL FILE FORMAT format_parquet
WITH
(
    FORMAT_TYPE = PARQUET,
    DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)

create EXTERNAL TABLE gold.extsales
WITH
(
    LOCATION = 'extsales',
    DATA_SOURCE = source_gold,
    FILE_FORMAT = format_parquet
)
AS 
select * from gold.sales

select * from gold.extsales