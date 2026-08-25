
-- پیدا کردن sysadmin
use master
select name from master.dbo.syslogins
where sysadmin=1

-------------------------------

-- پیدا کردن dbowner

--sql server 2000, 2005
select t1.*, t2.name,t3.name from 
sysmembers t1  inner join sysusers t2
on groupuid=t2.uid
inner join sysusers t3
on memberuid=t3.uid
where t2.name='db_owner'


/*
Grant SELECT ON [dbo].[paVahedeSanjeshKala] TO [Role_Paye]
GO
DENY SELECT ON [dbo].[paVahedeSanjeshKala] TO [Role_Paye]
GO
REVOKE SELECT ON [dbo].[paVahedeSanjeshKala] TO [Role_Paye]
GO
*/

-- پیدا کردن دسترسیها

select distinct t1.name,t1.object_id,t1.type_desc, t2.class_desc,t2.permission_name,t2.state_desc,t3.name as princ_name , t3.principal_id
from 
sys.objects t1  inner join  sys.database_permissions t2
on t1.object_id = t2.major_id inner join sys.database_principals t3 on t2.grantee_principal_id=t3.principal_id 
--where t2.state='d' 


*/

--EXEC sp_droprolemember N'db_datareader', N'mrs_dts'

sp_helprolemember 'db_owner'
go
sp_helprolemember 'db_datareader'
go
sp_helprolemember 'db_datawriter'
go
sp_helprolemember 'db_securityadmin'

----------------------

grant view server state to mohseni


------------------------------------------------------------
sp_change_users_login 'Update_One','footballcupowner','footballcupowner'

----------------------------------------

/************قرار دادن 
go
در یک خط بعد
********/

/* حتما باید
RESULT TO TEXT
باشد

*/
/*************************************************/

select  'sp_change_users_login ''Update_One'','''+ t1.name+''','''+ t1.name+'''
GO
'
from
(select name from master.dbo.syslogins) t1



-- روش بهتر

select  'sp_change_users_login ''Update_One'','''+ t1.name+''','''+ t1.name+''+ CHAR(13) +'GO'+char(13)

from
(select name from master.dbo.syslogins) t1