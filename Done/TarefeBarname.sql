
--SELECT        GUID, BarnameGuid, TarefeMahaneGuid, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, Barchasb, Date, StartTime, 
--                         TarefehTypePazireshInfoGUID, Mogyyat
--FROM            IRIB_Contract.dbo.TarefeBarname

 --insert into IRIB_Contract.dbo.TarefeBarname
select NEWID(),  * from (
 select distinct 
BarnameGuid  , TarefeMahaneGuid , 

 '2026-12-10' Created, 0 ConvertID,  '00000000-0000-0000-0000-000000000000' CreatedBy,
 '' CreatedByIP, '2026-12-10'  LastModified,
 '00000000-0000-0000-0000-000000000000' 
 LastModifiedBy, '' LastModifiedByIP, null Deleted, null DeletedBy, 
null DeletedByIP, 0 IsDelete, '' Barchasb, null Date, null StartTime, 
    '3E03C57D-ABC5-4F93-AD32-AF0EF316A19B' TarefehTypePazireshInfoGUID,1  Mogyyat

from (


SELECT  distinct  





  ( select  guid  from   [IRIB_Contract]..TarefehAgahi 
  where 
  
  PackageTarefehGUID=( select    GUID  from   IRIB_Contract.dbo. PackageTarefehAgahi
 where    ResanehGUID=(select top (1) GUID  from
 [IRIB_Contract]..Resaneh where ConvertID = shabake1427 .T1427_CODE)   
 and AgahiModelGUID=( select top 1 guid
	from [IRIB_Contract].[dbo].[AgahiModel] where ConvertID = T1451_SER  )
				and MeliyatGUID = 	N'6724d609-0d1a-4823-830c-fe3a0a889aa0'
				and StartDate=cast(dbo.[ShamsitoMiladi]( T1413_START_DATE) as datetime) and   
 EndDate =cast(dbo.[ShamsitoMiladi]( case when  T1413_END_DATE ='14041230' then '14041229' else  T1413_END_DATE  end  ) as datetime) 
   
 )   and  Tarefeh = T1413_PRICE  and Tabageh =T1413_GENERAL_CODE  
  
  
  ) TarefehAgahiGuid  , 'EEA585D9-92A0-4482-ABEB-B5AF7C17EC63' GroupGuid 
  
  --TabageAsnafGuid
  
  ,
  (select a.GUID   from  [IRIB_Contract] .. 
  TarefeMahane a where a.ResanehGuid = (select top (1) GUID  from
 [IRIB_Contract]..Resaneh where ConvertID = shabake1427 .T1427_CODE)  
 and  StartDate =(select   [StartDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =
	left( P051.ENT_1454.PROG_DATE_1454 ,4) and [MonthNumber] 
	=  substring( cast(P051.ENT_1454.PROG_DATE_1454 as nvarchar(50)),5,2 )   )  
	and    EndDate = (select   [EndDateMiladi]
	
	from  Dim_Month_1405 where [PersianYear] =
	left( P051.ENT_1454.PROG_DATE_1454 ,4) and [MonthNumber] =
	substring( cast(P051.ENT_1454.PROG_DATE_1454 as nvarchar(50)),5,2 )  ) 
	and IsDelete =0 and  not ConvertID is null )
	 as TarefeMahaneGUID 




  ,
(SELECT        TOP (1) Title
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE) 
as resane 
 ,
 
 (SELECT        guid
FROM            IRIB_Contract.dbo.Barname where barname1449.T1449_SER = ConvertID
and  ResanehGUID = (SELECT        TOP (1) GUID
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE)  )

as barnameguid
, 
(  select Name from  [IRIB_Contract]..  MahalPakhshAgahi
where IsDelete =0 and Gkey = T1453_SER ) MahalPakhshAgahi ,
  ((select top (1) Title  from  [IRIB_Contract]..Resaneh where
  ConvertID = shabake1427.T1427_CODE) 
+ '-' + N'داخلی' + '-' +(SELECT        TOP (1) Name
FROM            IRIB_Contract.dbo.AgahiModel where ConvertID = T1451_SER  ) )
aa

 ,T1413_GENERAL_CODE 
FROM            P041.ENT_1427 AS shabake1427 INNER JOIN
                         P051.ENT_1449 AS barname1449 ON shabake1427.T1427_CODE = 
						 barname1449.T1427_CODE INNER JOIN
                         P051.ENT_1426 AS pakhsh1426 ON barname1449.T1449_SER = 
						 pakhsh1426.T1449_SER INNER JOIN
                         P051.ENT_1450 AS shabakebarname1450 ON shabake1427.T1427_CODE =
						 shabakebarname1450.T1427_CODE AND pakhsh1426.T1450_SER = 
						 shabakebarname1450.T1450_SER INNER JOIN
                         P051.ENT_1425 AS baksagahi1425 INNER JOIN
                         P051.ENT_1454 ON baksagahi1425.SOX_SER = P051.ENT_1454.SOX_SER
						 ON pakhsh1426.PROG_SER = baksagahi1425.PROG_SER INNER JOIN
                         P051.ENT_1413 ON P051.ENT_1454.T301_HEAD = P051.ENT_1413.T301_HEAD
						 INNER JOIN
                         P051.ENT_3313 ON P051.ENT_1454.SOX_SER = P051.ENT_3313.SOX_SER 
						 
						left join   SENF   on 
						 P051.ENT_3313.T3313_SENF = SENF.CODE ) pp

						 where not  pp.TarefeMahaneGUID is null  ) oo