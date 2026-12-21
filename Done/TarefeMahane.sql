
 
 


 
-- insert into [IRIB_Contract]..TarefeMahane 

--select newid() GUID, ResanehGuid, 
     
--	(select   [StartDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah ) StartDate,
--	(select   [EndDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah )  
--	EndDate, null  MonthPakhshGuid, 
--	Created, ConvertID, CreatedBy, CreatedByIP, 
--	LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete


--from (
--SELECT  distinct       
--     (select top (1) guid  from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) ResanehGuid

--  ,left( P051.ENT_1454.PROG_DATE_1454 ,4) sal , substring(
--  cast(P051.ENT_1454.PROG_DATE_1454 as nvarchar(50)),5,2 ) mah 
--FROM            P051.ENT_1454 INNER JOIN
--                         P051.ENT_1413 ON P051.ENT_1454.T301_HEAD = P051.ENT_1413.T301_HEAD INNER JOIN
--                         P051.ENT_1425 ON P051.ENT_1454.SOX_SER = P051.ENT_1425.SOX_SER
--						 where not P051.ENT_1454.PROG_DATE_1454  is null 
--) T 
--outer apply (

 
 
 --insert into  [IRIB_Contract]. [dbo].[TabageAsnaf]
-- select  NEWID(),   * from ( 
--SELECT  distinct    TarefeMahaneGuid TarefeMahaneGuid, '2026-12-09' Created,
--0 ConvertID,  '00000000-0000-0000-0000-000000000000'   CreatedBy, 'convert'
--CreatedByIP,  '2026-12-09'  LastModified,  
--'00000000-0000-0000-0000-000000000000'
-- LastModifiedBy, 
--' ' LastModifiedByIP,null  Deleted, null DeletedBy, null DeletedByIP, 0  IsDelete
  
-- from  (

--select distinct  ResanehGuid , 
-- (select a.GUID   from  [IRIB_Contract] ..  TarefeMahane a where a.ResanehGuid =t.ResanehGuid 
-- and  StartDate =(select   [StartDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah )  
--	and    EndDate = (select   [EndDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah ) 
--	and IsDelete =0 and  not ConvertID is null ) as TarefeMahaneGUID ,
--	(select   [StartDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah ) StartDate,
--	(select   [EndDateMiladi]
	
--	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah )  
--	EndDate, 

--	   ( select Name from [IRIB_Contract]..[Group]  where ConvertID =CODEsenf ) as senf  
--,
	   
--	---case when 
--	( select Name from [IRIB_Contract]..[Group]  where GUID =
--		( SELECT        PGroupGUID
--FROM            IRIB_Contract.dbo.[Group] where ConvertID =CODEsenf ) 
--		)  as senfpname --is null then  
	
--	, 
--	case when ( select PGroupGUID from [IRIB_Contract]..[Group]  where GUID =
--		( SELECT        PGroupGUID
--FROM            IRIB_Contract.dbo.[Group] where ConvertID =CODEsenf ) 
--		) is null then 
--		   ( select guid from [IRIB_Contract]..[Group]  where ConvertID =CODEsenf )
--		   else
		    
--(select GUID from [IRIB_Contract]..[Group]  where GUID =
--		( SELECT        PGroupGUID
--FROM            IRIB_Contract.dbo.[Group] where ConvertID =CODEsenf ) 
--		) 

--		end 

--as senfPguid


--from (
--SELECT  distinct  SENF.CODE CODEsenf,     
--     (select top (1) guid  from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) ResanehGuid

--  ,left( P051.ENT_1454.PROG_DATE_1454 ,4) sal , substring(
--  cast(P051.ENT_1454.PROG_DATE_1454 as nvarchar(50)),5,2 ) mah 
--FROM            P051.ENT_1454 INNER JOIN
--                         P051.ENT_1413 ON P051.ENT_1454.T301_HEAD = P051.ENT_1413.T301_HEAD INNER JOIN
--                         P051.ENT_1425 ON P051.ENT_1454.SOX_SER = P051.ENT_1425.SOX_SER INNER JOIN
--                         P051.ENT_3313 ON P051.ENT_1454.SOX_SER = P051.ENT_3313.SOX_SER INNER JOIN
--                         SENF ON P051.ENT_3313.T3313_SENF = SENF.CODE


--						 where not P051.ENT_1454.PROG_DATE_1454  is null 
--) T 
--outer apply (


--SELECT      TOP 1   GUID, NameSoudi, Gkey, '2026-12-08'  Created, ConvertID,'00000000-0000-0000-0000-000000000000'  CreatedBy, CreatedByIP,
-- '2026-12-08'  LastModified,'00000000-0000-0000-0000-000000000000'  LastModifiedBy, LastModifiedByIP, NUlL  Deleted, NUlL DeletedBy,NUlL  DeletedByIP, 
-- 0 IsDelete, NUlL ZaribType_PazireshInfoGuid, NUlL Deactivated, NUlL DeactivatedBy, 
--                        NUlL  DeactivatedByIP, 0 IsDeactivated,NUlL  MogyatType
--FROM           [IRIB_Contract].. MogyatBox  ) B

-- ) as y
--  ) Tarefeh
 
--SELECT        GUID, GroupGuid, TabageAsnafGuid, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
--FROM            IRIB_Contract.dbo.Asnaf
 
 --update   [IRIB_Contract].[dbo].[Asnaf] set IsDelete =1 , CreatedByIP ='hazf' where IsDelete =0

-- insert into  [IRIB_Contract].[dbo].[Asnaf]

SELECT   newid()  GUID , groupzirmajmoee.GUID  GroupGuid ,

( select  GUID  from    IRIB_Contract.dbo.TabageAsnaf where TarefeMahaneGuid =   y. TarefeMahaneGuid )
TabageAsnafGuid
,  '2026-12-09' Created,
0 ConvertID,  '00000000-0000-0000-0000-000000000000'   CreatedBy, 'convert'
CreatedByIP,  '2026-12-09'  LastModified,  
'00000000-0000-0000-0000-000000000000'
 LastModifiedBy, 
' ' LastModifiedByIP,null  Deleted, null DeletedBy, null DeletedByIP, 0  IsDelete
  
 from  (

select distinct  ResanehGuid , 
 (select a.GUID   from  [IRIB_Contract] ..  TarefeMahane a where a.ResanehGuid =t.ResanehGuid 
 and  StartDate =(select   [StartDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah )  
	and    EndDate = (select   [EndDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah ) 
	and IsDelete =0 and  not ConvertID is null ) as TarefeMahaneGUID ,
	(select   [StartDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah ) StartDate,
	(select   [EndDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =sal and [MonthNumber] =mah )  
	EndDate, 

	   ( select Name from [IRIB_Contract]..[Group]  where ConvertID =CODEsenf ) as senf  
,
	   
	---case when 
	  ( select Path from [IRIB_Contract]..[Group]  where ConvertID =CODEsenf ) as senfpat 

 


from (
SELECT  distinct  SENF.CODE CODEsenf,     
     (select top (1) guid  from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) ResanehGuid

  ,left( P051.ENT_1454.PROG_DATE_1454 ,4) sal , substring(
  cast(P051.ENT_1454.PROG_DATE_1454 as nvarchar(50)),5,2 ) mah 
FROM            P051.ENT_1454 INNER JOIN
                         P051.ENT_1413 ON P051.ENT_1454.T301_HEAD = P051.ENT_1413.T301_HEAD INNER JOIN
                         P051.ENT_1425 ON P051.ENT_1454.SOX_SER = P051.ENT_1425.SOX_SER INNER JOIN
                         P051.ENT_3313 ON P051.ENT_1454.SOX_SER = P051.ENT_3313.SOX_SER INNER JOIN
                         SENF ON P051.ENT_3313.T3313_SENF = SENF.CODE


						 where not P051.ENT_1454.PROG_DATE_1454  is null 
) T 
outer apply (


SELECT      TOP 1   GUID, NameSoudi, Gkey, '2026-12-08'  Created, ConvertID,'00000000-0000-0000-0000-000000000000'  CreatedBy, CreatedByIP,
 '2026-12-08'  LastModified,'00000000-0000-0000-0000-000000000000'  LastModifiedBy, LastModifiedByIP, NUlL  Deleted, NUlL DeletedBy,NUlL  DeletedByIP, 
 0 IsDelete, NUlL ZaribType_PazireshInfoGuid, NUlL Deactivated, NUlL DeactivatedBy, 
                        NUlL  DeactivatedByIP, 0 IsDeactivated,NUlL  MogyatType
FROM           [IRIB_Contract].. MogyatBox  ) B

 ) as y
outer apply 
( select GUID , Name  
from  [IRIB_Contract]..[Group] where Path like N'' + y.senfpat +'%')
groupzirmajmoee
 


