-- paging

set statistics io on
set statistics time on 

declare 
@pageno int=3
,@pagesize int =10

select  cte.* from 
(
select ROW_NUMBER() over(order by objectid) as rownum, * from AppObject
) as cte
where cte.rownum  between (@pageno-1)*@pagesize+1 and @pageno*@pagesize

-- روش دوم
select *
from AppObject order by ObjectId
offset 5 rows fetch first 10 rows only   -- offset : نقطه شروع
--offset 5 rows 


/*
-- خالی کردن بافر
dbcc dropcleanbuffers
checkpoint
*/