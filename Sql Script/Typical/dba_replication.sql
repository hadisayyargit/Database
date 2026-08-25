sp_browsereplcmds '0x0008385600011FDB000100000000','0x0008385600011FDB000100000000'


-- 2136201

-- صف 
select 
*
--count(* )
-- delete
from pdistribution.dbo.msrepl_commands
where 
xact_seqno=0x0008385600011F15001B00000000  
--and  article_id=41 
and command_id=1

sp_helpsubscription
sp_helppublication

select * from pdistribution.dbo.msarticles
where article='abAnbarKala'
order by article

select * from distribution.dbo.mspublications
where publication_id in (5,37)

----------------------------------

select t2.publication, t1.article from msarticles t1
inner join mspublications t2 on t1.publication_id=t2.publication_id
group by t2.publication, t1.article

-----------------
-- سرورهای فرستده به این سرور
select * from MSrepl_originators 
-----------------
-- جدولی که زمان درج در 
-- distribution 
--را نشان میدهد
select * from pdistribution.dbo.mspublications
-----------------

select * from mssubscriptions

/****** دیدن آخرین اطلاعات صف ******/
SELECT TOP 10 *
  FROM [PDistribution].[dbo].[MSdistribution_history]
order by time desc
--------------------------

--------------غیر فعال کردن replicationها---------
use [master]
exec sp_dropdistributor @no_checks = 1
GO

--------------------------
--تنظیم retention time
-- زمانبندی خالی شدن صف 
-- بعد از این زمان اگر رفع خطا صورت نپذیرد رپلیکیشن غیر فعال می شود
use master
go
sp_changedistributiondb 'distribution', N'max_distretention', 72
--------------------------

/*********************************حل مشکل ***********************/

The subscription(s) have been marked inactive and must be reinitialized.

0 = Inactive
1 = Subscribed
2 = Active

update distribution..MSsubscriptions set status = 2 where 
publication_id = 19 and status=0 and subscriber_db='mis_'