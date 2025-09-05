-- remember to create views for calendar, customers, sales etc

create view gold.territories
AS
select * from OPENROWSET(
    BULK 'https://azureprojectsa.blob.core.windows.net/silver/Territories/',
    FORMAT = 'PARQUET'
)
as query17
