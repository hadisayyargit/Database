
 reorganize (dimdate)


select OBJECT_NAME(object_id),avg_fragment_size_in_pages,avg_fragmentation_in_percent,fragment_count,* from  sys.dm_db_index_physical_stats(OBJECT_ID('payvanddw'),0,-1,0,null) ss
order by ss.avg_fragmentation_in_percent desc
