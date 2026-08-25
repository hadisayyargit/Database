EXEC sp_configure 'advanced option', 1
GO
RECONFIGURE
GO

sp_configure 'clr enabled', 1;
GO
RECONFIGURE
GO

sp_configure 'Agent XPs', 1;
GO
RECONFIGURE
GO

EXEC sp_configure 'xp_cmdshell', 1
GO
RECONFIGURE
GO




select  FORMAT(GETDATE(),  'yyyyMMdd', 'en-US') , FORMAT(GETDATE(),  'yyyyMMdd', 'fa-IR') 


DBCC SHRINKFILE (N'MIS_Log' , 0, TRUNCATEONLY)


/*
SQL 2005

DBCC FREESESSIONCACHE
DBCC FREEPROCCACHE
DBCC FREESYSTEMCACHE('ALL')
CHECKPOINT
DBCC DROPCLEANBUFFERS
GO




SQL 2008
http://msdn.microsoft.com/en-us/library/ms178529.aspx

در sql 2008 
 با استفاده از آدرس بالا يك 
 syntax  
 دارد كه ميتوان جزيي تر پاك كرد.

*/
/**************stored procedure and function calling*****************************************/
use reptest
go

/*
sp_test1 
go

sp_test1 @n1=2, @s1='dfgdf'
go

sp_test1 @n1=2
go

select dbo.fn_test1 (default, 5)
*/

/********************************************************/


-- ساخت جدول بدون داده از روی یک جدول
select * 
INTO Person2
from Person
where 1=2






INSERT INTO Table_1  (std_id, stdname)
       SELECT std_id, stdname
       FROM Table_2



SELECT std_id, stdname
INTO Table_1
FROM 
 Table_2

-- or select * 


/****************** find char_0 *************************/
select *
 from matafsili
where 
CHARINDEX(char(0), tafsilids)>0

/*
update matafsili
set [host_name]='modified'
where 
CHARINDEX(char(0), [host_name])>0

*/

/********************************************************/

-- دیدن دستور درحال اجرا
dbcc inputbuffer(66)

/**************************************/



SELECT Routine_NAME, Routine_definition FROM 
INFORMATION_SCHEMA.ROUTINES
WHERE 
Routine_NAME LIKE '%sp_MSins%' or
Routine_NAME LIKE '%sp_MSupd%' or 
Routine_NAME LIKE '%sp_MSdel%'


select name from sys.objects
inner join syscomments on sys.objects.object_id=syscomments.id
where syscomments.text like '%update_old%'



SELECT * FROM syscomments
WHERE  (text like '%[[]log]%' )


/***************** Link Server **************************/
select kalasn from pakala 
where kalasn not in 
	(select kalasn from openquery(tabrizs,'select kalasn from tabrizs.mis.dbo.pakala'))


/*
select * into table1 from openquery(tabrizs,'select kalasn from tabrizs.mis.dbo.pakala')
where kalasn not in
(select kalasn from pakala)

*/

/***************** Record Generator************************/
declare @i int
set @i=1
while @i<= 100000
begin
	INSERT INTO [test_kargar_day].[dbo].[Table_1]
           ([stdname])
     VALUES
           ('گچ پژ')
	set @i=@i+1
end

/***********اسکریپت حل مشکل suspect شدن بانکها************/

EXEC sp_resetstatus 'yourDBname';
ALTER DATABASE yourDBname SET EMERGENCY
DBCC checkdb('yourDBname')
ALTER DATABASE yourDBname SET SINGLE_USER WITH ROLLBACK IMMEDIATE
DBCC CheckDB ('yourDBname', REPAIR_ALLOW_DATA_LOSS)
ALTER DATABASE yourDBname SET MULTI_USER


/*** یک روش دیگر )تست شود********/
sp_configure 'allow updates',1

GO

begin tran
go
update master..sysdatabases set status = 0 
 where name='MIS'
---32768
Go
commit
go
shutdown with nowait
go

-- sp_configure 'allow updates',0
-- 
-- GO
-- 
-- Reconfigure with OVERRIDE


/*********************************************/

dbcc rebuild_Log('MIS', 'F:\MIS_log.ldf')


select 
t1.name as tablename , t2.name as columnname,t3.value as columndesc
from sys.tables t1
inner join sys.columns t2 on t1.object_id=t2.object_id
inner join sys.extended_properties t3 on t2.object_id=t3.major_id and t2.column_id=t3.minor_id



-------------
جداول temp
/*
 truncate table postdata
INSERT postdata   exec Safa_SaleOfSalesman '','','Z002'
select * from postdata;

*/



truncate table postdata
IF OBJECT_ID('tempDB..#tmp2', 'U') IS NOT NULL
DROP TABLE #tmp2;

select * into 
#tmp2
-- ##tmp2    -- for using in at another sessions
-- #tmp2 is unknown for another sessions
from postdata


select * from #tmp2


insert into #tmp2
select * from postdata
-------------------
-- پاک کردن بافر
dbcc dropcleanbuffers
checkpoint



--- server collation
1- server stop
2:shell command (in sqlserver setup pass): Setup /QUIET /ACTION=REBUILDDATABASE /INSTANCENAME=MSSQLSERVER /SQLSYSADMINACCOUNTS=BEHSAZAN\sayar /SAPWD= ev87-ce81  /SQLCOLLATION=Persian_100_CI_AS  


--تبدیل به باینری و برعکس
  select cast('هادي' as varbinary(100))
   select  CONVERT(varchar(max),0xE5C7CFED,20)
   select cast(0xE5C7CFED as varchar(max))
   ------------------

   */

   select  REPLACE( 'sp_change_users_login ', 'lo',CHAR(13)),'A'


   -- انتخاب از لیست مقادیر

   select t1.column1
		from 
		(
		values 
		('a'),
		('b'),
		('c')
				
		)   t1(column1)	
		------

		--- مجموعه ها
		   select t1.column1
		from 
		(
		values 
		('a'),
		('b'),
		('c')
				
		)   t1(column1)

		union --اجتماع
		-- union all --اجتماع با تکرار
		--intersect ---اشتراک
		--except   -- حذف مشترکات

		   select t2.column1
		from 
		(
		values 
		('b'),
		('c'),
		('d')
				
		)   t2(column1)

		------------- COALESCE ----
		DECLARE @NameList nvarchar(Max)

SELECT @NameList = COALESCE(@NameList + ', ', '') +
StoreName
FROM dimStores

SELECT @NameList



   -- تبدیل سطرها به تک سطر با جداکننده
   
select cast(Team.LName as varchar(10))  + ', ' from   team
FOR XML PATH('')  


