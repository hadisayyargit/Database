SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
SELECT DB_NAME() AS DatabaseName,
       SCHEMA_NAME(o.Schema_ID) AS SchemaName,
       OBJECT_NAME(s.[object_id]) AS TableName,
       i.name AS IndexName,
       s.user_updates,
       s.system_seeks + s.system_scans + s.system_lookups AS [System usage]
       INTO #TempUnusedIndexes
FROM   sys.dm_db_index_usage_stats s INNER JOIN sys.indexes i
            ON  s.[object_id] = i.[object_id] AND s.index_id = i.index_id
                                     INNER JOIN sys.objects o
            ON  i.object_id = O.object_id
WHERE  1 = 2

EXEC sp_MSForEachDB 
     'USE [?];
INSERT INTO #TempUnusedIndexes
SELECT TOP 20
  DB_NAME() AS DatabaseName
, SCHEMA_NAME(o.Schema_ID) AS SchemaName
, OBJECT_NAME(s.[object_id]) AS TableName
, i.name AS IndexName
, s.user_updates
, s.system_seeks + s.system_scans + s.system_lookups
AS [System usage]
FROM sys.dm_db_index_usage_stats s
INNER JOIN sys.indexes i ON s.[object_id] = i.[object_id]
AND s.index_id = i.index_id
INNER JOIN sys.objects o ON i.object_id = O.object_id
WHERE s.database_id = DB_ID()
AND OBJECTPROPERTY(s.[object_id], ''IsMsShipped'') = 0
AND s.user_seeks = 0
AND s.user_scans = 0
AND s.user_lookups = 0
AND i.name IS NOT NULL
ORDER BY s.user_updates DESC'

SELECT TOP 20 * FROM   #TempUnusedIndexes
ORDER BY [user_updates] DESC

DROP TABLE #TempUnusedIndexes


/* unused indexes */
SELECT DB_NAME()     AS dbname
      ,o.name        AS tablename
      ,i.name        AS indexname
      ,i.index_id
      ,user_seeks + user_scans + user_lookups AS total_reads
      ,user_updates  AS total_writes
      ,(
           SELECT SUM([p].[rows])
           FROM   sys.partitions p
           WHERE  p.index_id = s.index_id
                  AND s.object_id = p.object_id
       ) AS number_of_rows
      ,s.last_user_lookup
      ,s.last_user_scan
      ,s.last_user_seek
FROM   sys.indexes i
       INNER JOIN sys.objects o
            ON  i.object_id = o.object_id
       LEFT OUTER JOIN sys.dm_db_index_usage_stats s
            ON  i.index_id = s.index_id
                AND s.object_id = i.object_id
WHERE  OBJECTPROPERTY(o.object_id ,'IsUserTable') = 1
       AND ISNULL(s.database_id ,DB_ID()) = DB_ID()
       AND (
                   ISNULL(s.last_user_seek   ,'19000101')<DATEDIFF(MONTH ,-1 ,GETDATE())
               AND ISNULL(s.last_user_scan   ,'19000101')<DATEDIFF(MONTH ,-1 ,GETDATE())
               AND ISNULL(s.last_user_lookup ,'19000101')<DATEDIFF(MONTH ,-1 ,GETDATE())
           )
ORDER BY total_reads  DESC;

