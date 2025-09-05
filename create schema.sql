select * from OPENROWSET(
    BULK 'https://azureprojectsa.dfs.core.windows.net/silver/Calendar/',
    FORMAT = 'PARQUET'
)
as query1


create schema gold;


