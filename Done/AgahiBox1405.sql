--select

--'INSERT INTO [dbo].[AgahiBox]([GUID],[BoxGUID],
--[Barchasb],[StartTime],[MahalPakhshAgahiGUID],
--[Created],[ConvertID],[CreatedBy],[CreatedByIP]
----           ,[LastModified],[LastModifiedBy],
--[LastModifiedByIP],[Deleted],[DeletedBy],[DeletedByIP]
--,[IsDelete],[Time],[Deactivated]
--           ,[DeactivatedBy],[DeactivatedByIP],[IsDeactivated]
--,[BoxClosed],[ManePaziresh],[PakhshDate],[AgahiBoxCode])
--values(',
--'
 --select * from  [IRIB_Contract]..box
  


--  'INSERT INTO [dbo].[Box]
--           (,,,,[Barchasb],[BarnameGUID],[StatusGUID],[Created],[ConvertID],[CreatedBy],[CreatedByIP]
--           ,[LastModified],[LastModifiedBy],[LastModifiedByIP],[Deleted],[DeletedBy],[DeletedByIP],[IsDelete],[BarnameTypePazireshInfoGUID]
--           ,[ManePakhsh],[StatusBeforeTagvimGUID],[TagvimManePaziresh],[BarnameBarchasbGUID])
--Values (
--select 
--            newid() [GUID]
--           ,(select guid from Resaneh where ConvertID = ( T1427_code  )) [ResanehGUID]
--           ,ASD_IdentityServer.dbo.ShamsitoMiladi(  prog_DATE  ) [Date]
--           ,''' || TO_CHAR(BEGIN_TIME, 'HH24:MI')  [StartTime]
--           ,N''' || T1426_DESC || '''
--           ,(select guid from barname where ConvertID = (''' || T1449_ser || '''))
--           ,''E12E452F-DA02-4427-A035-78152900C2C7''
--           , ''2026-08-09''
--           , ''' || cast(prog_ser as varchar(30)) || '''
--           , ''00000000-0000-0000-0000-000000000000''
--           , ''DATA CONVERT''
--           , ''2026-08-09''
--           , ''00000000-0000-0000-0000-000000000000''
--           , ''DATA CONVERT''
--           , NULL
--           , NULL
--           , NULL
--           , 0
--           ,NULL
--           ,' || T1426_FLAG || '
--           ,NULL
--           ,0
--           ,(select top(1)guid from [BarnameBarchasb] where [Name] = N''' || T1426_Desc || ''' and [BarnameGUID] = (select guid from barname where ConvertID = (''' || T1449_ser || ''')) )
--           )
--           ' as res,
--           ROW_number() over (order by prog_ser) as rn
--from p051.ENT_1426
--select    * from [IRIB_Contract]..box
 --INSERT INTO [dbo].[AgahiBox]


 INSERT INTO [IRIB_Contract].[dbo].[AgahiBox] 
 select * from ( 
select    
    newid() [GUID] ,

   isnull((select top 1  GUID from [IRIB_Contract]..box where
      replace(ConvertId ,'1405_','') =   cast(PROG_SER as nvarchar(60)) 
	  and LastModifiedByIP ='DATA CONVERT*')
,  ((select top 1  GUID from [IRIB_Contract]..box where
       replace(ConvertId ,'1405_','') =  cast(PROG_SER as nvarchar(60)))))
	BoxGUID  
,  T1425_LABLE   [Barchasb]   
,   B_TIME  [StartTime]    
,(select top 1 GUID from  [IRIB_Contract].. MahalPakhshAgahi where gkey =   
  T1453_SER  ) [MahalPakhshAgahiGUID]
, '2026-08-09'  [Created]
,    SOX_SER    [ConvertID] 
,  '00000000-0000-0000-0000-000000000000' [CreatedBy]
,   'DATA CONVERT*'  [CreatedByIP] 
,  '2026-08-09'  [LastModified] 
,  '00000000-0000-0000-0000-000000000000' [LastModifiedBy] 
, 'DATA CONVERT' [LastModifiedByIP] 
, NULL [Deleted] , NULL [DeletedBy] , NULL [DeletedByIP] , 0 [IsDelete]
,  case when MAXIMUM_TIME is NULL then 'NULL' else  MAXIMUM_TIME  
end   [Timea] 
,NULL [Deactivated] ,NULL [DeactivatedBy] ,NULL [DeactivatedByIP] 
,0 [IsDeactivated],1 [BoxClosed] ,0 [ManePaziresh] 
,ASD_IdentityServer.dbo.ShamsitoMiladi(PROG_DATE_1425) [PakhshDate] 
,  SOX_SER  [AgahiBoxCode] 
 from  p051. ENT_1425
 ) as TT

 where not    exists( select top 1 1 from [IRIB_Contract].[dbo].[AgahiBox] b
 where  b.BoxGUID =tt.BoxGUID and b.StartTime = tt.StartTime 
 and b.MahalPakhshAgahiGUID = tt.MahalPakhshAgahiGUID 
 and b.PakhshDate = tt.PakhshDate and b.AgahiBoxCode =tt.AgahiBoxCode 
 
 )
--select * from p041.ent_1425

--SELECT        GUID, BoxGUID, Barchasb, StartTime, MahalPakhshAgahiGUID, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, Time, Deactivated, 
--                         DeactivatedBy, DeactivatedByIP, IsDeactivated, BoxClosed, ManePaziresh, PakhshDate, AgahiBoxCode
--FROM            IRIB_Contract.dbo.AgahiBox

 