
   --NEWID()   GUID,

   --delete  [IRIB_Contract].. PackageTarefehAgahi where not  ConvertID  is null  
   --delete    [IRIB_Contract]..TarefehAgahi where not  ConvertID  is null
   --select distinct T1413_MELIAT from [P051].[ENT_1413] 

   ----******1******1404  PackageTarefehAgahi  
--   insert into [IRIB_Contract].. PackageTarefehAgahi
--select  NEWID()   GUID, * from (
--SELECT   distinct  ((select top (1) Title  from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) 
--+ '-' + N'داخلی' + '-' +(SELECT        TOP (1) Name
--FROM            IRIB_Contract.dbo.AgahiModel where ConvertID = T1451_SER  ) ) Name,
--cast(dbo.[ShamsitoMiladi]( T1413_START_DATE) as datetime)  StartDate,   
 
--cast(dbo.[ShamsitoMiladi]( case when  T1413_END_DATE ='14041230' then '14041229' else  T1413_END_DATE  end  ) as datetime) 
 
--EndDate, 
--(select top (1) guid from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) ResanehGUID, 
  
--Created,  1  ConvertID, CreatedBy, 1 CreatedByIP, LastModified,
--LastModifiedBy, LastModifiedByIP,   Deleted, DeletedBy, DeletedByIP, 
--IsDelete, Deactivated,
--DeactivatedBy, 
--                        DeactivatedByIP, IsDeactivated, 
--					null TabageMeyar,  ( select top 1 guid
--					from [IRIB_Contract].[dbo].[AgahiModel] where ConvertID = T1451_SER  )
--					AgahiModelGUID, N'6724d609-0d1a-4823-830c-fe3a0a889aa0' MeliyatGUID  
						  
--FROM            P051.ENT_1413

--outer apply ( select   top 1   Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, Deactivated,
--DeactivatedBy, 
--                        DeactivatedByIP, 0 IsDeactivated   from [IRIB_Contract].. PackageTarefehAgahi where IsDelete =0   ) T

--) as dd

-------------------------------------------






--select  T1413_code , T1413_GENERAL_CODE , T1413_PRICE , count(1) 
--from  P051.ENT_1413 
--where T1427_CODE =64 and T1451_SER = 6 and T1413_MELIAT=1 
--group by T1413_CODE , T1413_GENERAL_CODE , T1413_PRICE 
--order by T1413_PRICE 



--رادیو 25 
 --delete IRIB_Contract.dbo. TarefehAgahi  where not  ConvertID is null 





 -----********************************************1404  TarefehAgahi   
-- insert into  IRIB_Contract.dbo. TarefehAgahi 

--SELECT   

-- newid() GUID, ( select    GUID  from   IRIB_Contract.dbo. PackageTarefehAgahi
-- where    ResanehGUID=(select top (1) GUID  from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE)   
-- and AgahiModelGUID=( select top 1 guid
--						from [IRIB_Contract].[dbo].[AgahiModel] where ConvertID = T1451_SER  )
--				and MeliyatGUID = 	N'6724d609-0d1a-4823-830c-fe3a0a889aa0'
--				and StartDate=cast(dbo.[ShamsitoMiladi]( T1413_START_DATE) as datetime) and   
-- EndDate =cast(dbo.[ShamsitoMiladi]( case when  T1413_END_DATE ='14041230' then '14041229' else  T1413_END_DATE  end  ) as datetime) 
   
-- )   PackageTarefehGUID,  T1413_PRICE Tarefeh,  T1413_GENERAL_CODE  Tabageh, null Darsad,
-- case when  
-- exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE
-- and  Path like N'/2/%'  ) ) and  T1413_GENERAL_CODE <= 25
  
-- or  exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE
-- and  Path like N'/1/%'  ) )  and  T1413_GENERAL_CODE <= 35
-- then    0 else
  
-- 1 end   Mazad,
 
--	 Created, [T1413_CODE]  ConvertID,
--CreatedBy, CreatedByIP, LastModified, LastModifiedBy,
--LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
 
----[T1413_CODE]  , T1427_CODE, T1413_PRICE
--FROM            P051.ENT_1413
--outer apply 
--(SELECT      top 1     '2026-12-07'  Created,  
--  '00000000-0000-0000-0000-000000000000' CreatedBy, 
--  CreatedByIP, '2026-12-07' LastModified, '00000000-0000-0000-0000-000000000000' LastModifiedBy,
--LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
--FROM            IRIB_Contract.dbo.TarefehAgahi
--WHERE        (IsDelete = 0)) T

----***********************************************************


-- insert  into  [IRIB_Contract].. PackageTarefehAgahi
--SELECT      NEWID()   GUID, T1413_TITLE  Name,
-- cast(dbo.[ShamsitoMiladi]( T1413_START_DATE) as datetime)  StartDate,   
 
-- cast(dbo.[ShamsitoMiladi]( case when  T1413_END_DATE ='14041230' then '14041229' else  T1413_END_DATE  end  ) as datetime) 
 
-- EndDate, 
--  (select top (1) guid from  [IRIB_Contract]..Resaneh where ConvertID = T1427_CODE) ResanehGUID, 
  
--  Created,  T1413_CODE  ConvertID, CreatedBy, id CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP,   Deleted, DeletedBy, DeletedByIP, 
--  IsDelete, Deactivated,
--  DeactivatedBy, 
--                         DeactivatedByIP, IsDeactivated, 
--						null TabageMeyar,  ( select top 1 guid
--						from [IRIB_Contract].[dbo].[AgahiModel] where ConvertID = T1451_SER  )
--						AgahiModelGUID, N'6724d609-0d1a-4823-830c-fe3a0a889aa0' MeliyatGUID  
						  
--FROM            P051.ENT_1413

--outer apply ( select   top 1   Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, Deactivated,
--  DeactivatedBy, 
--                         DeactivatedByIP, IsDeactivated   from [IRIB_Contract].. PackageTarefehAgahi where IsDelete =0   ) T

 --select * from  [IRIB_Contract]..Resaneh where ConvertID =4 


 --select count(1) , T1413_START_DATE ,T1413_END_DATE , T1427_CODE ResanehGUID , T1413_MELIAT
 --   ,T1451_SER AgahiModelGUID  from P051.ENT_1413 
 --group by T1413_START_DATE ,T1413_END_DATE , T1427_CODE ,T1451_SER ,T1413_MELIAT
 ---,  T1413_GENERAL_CODE ,
 

 --update IRIB_Contract.dbo. TarefehAgahi set Mazad =0  where not  ConvertID is null

 --insert into IRIB_Contract.dbo. TarefehAgahi 

--  select   T1413_PRICE Tarefeh, T1427_CODE  codeshabake ,  T1413_CODE  as codetabaghe 
--  ,T1413_GENERAL_CODE
--  from P051.ENT_1413 

--  where T1413_START_DATE ='14040101' and T1413_END_DATE ='14041230'and T1427_CODE =21 and T1451_SER=1 
--  and T1413_MELIAT =1 
--   order by  codetabaghe

--  --T1413_GENERAL_CODE---طبفه اختصاصی
--  select distinct T1413_GENERAL_CODE   from [P051].[ENT_1413]

