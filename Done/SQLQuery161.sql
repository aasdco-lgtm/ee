
--SELECT      top 1  GUID, TarefehAgahiGuid, GroupGuid,
--TabageAsnafGuid, Tabage, Darsad, TarefeBarnameGuid,
--MahalPakhshAgahiGuid, Created, ConvertID,
--CreatedBy, CreatedByIP, LastModified, LastModifiedBy,
--LastModifiedByIP, Deleted, 
--                         DeletedBy, DeletedByIP, IsDelete
--FROM         [IRIB_Contract] .. TarefeBarnameGroup
 --delete [IRIB_Contract] .. TarefeBarnameGroup where ConvertID =0 
  --insert into  [IRIB_Contract] .. TarefeBarnameGroup
  --select * from [IRIB_Contract]. [dbo].[TabageAsnaf]
  -- select * from [IRIB_Contract]. [dbo].[TarefeMahane]
  insert into  [IRIB_Contract] .. TarefeBarnameGroup

 select newid(), * from (

select  distinct  TarefehAgahiGuid, null GroupGuid,
 ( SELECT     TabageAsnaf.GUID   
FROM            IRIB_Contract.dbo.TabageAsnaf INNER JOIN
     IRIB_Contract.dbo.TarefeMahane
	 ON IRIB_Contract.dbo.TabageAsnaf.TarefeMahaneGuid
	 = IRIB_Contract.dbo.TarefeMahane.GUID

 where   TarefeMahane.GUID =gg.TarefeMahaneGUID and TarefeMahane .IsDelete =0
 and TarefeMahane .ConvertID =0  and TarefeMahane. ResanehGuid =gg.resaneguid   )
 TabageAsnafGuid, 

case when noeaghahi = 2 and T1413_GENERAL_CODE >=25  then 25 
else   case when noeaghahi = 1 and T1413_GENERAL_CODE >=35  then 35 
else  T1413_GENERAL_CODE end end 

 Tabage, 
case when asli = 1 then      LTRIM(RTRIM(
        REPLACE(
            SUBSTRING(T1413_TITLE, CHARINDEX('+', T1413_TITLE) + 1, LEN(T1413_TITLE)),
            '%',
            ''
        )
    ))   else NULl end  Darsad, TarefeBarnameGuid,
MahalPakhshAgahiGuid,  '2026-12-10'   Created,  11 ConvertID,
  '00000000-0000-0000-0000-000000000000' CreatedBy, '' CreatedByIP, 
  '2026-12-10'   LastModified,

  '00000000-0000-0000-0000-000000000000' 
  LastModifiedBy,
'' LastModifiedByIP,Null  Deleted, 
                        Null DeletedBy, Null DeletedByIP,0  IsDelete
						  

from (

 select * ,  
   ( select guid  from  IRIB_Contract.dbo.TarefeBarname b
  where b.BarnameGuid = ffff.BarnameGuid 
  and b.TarefeMahaneGuid = ffff. TarefeMahaneGuid)  TarefeBarnameGuid
 
 
 from (
 
SELECT   distinct   T1413_TITLE,   
  case when  
 exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID
 = shabake1427 .T1427_CODE
 and  Path like N'/2/%'  ) ) and  T1413_GENERAL_CODE <= 25
  
 or  exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID = shabake1427 .T1427_CODE
 and  Path like N'/1/%'  ) )  and  T1413_GENERAL_CODE <= 35
 then    0 else
  
 1 end   as asli,


   case when  
 exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID
 = shabake1427 .T1427_CODE
 and  Path like N'/2/%'  ) ) 
  then 2 else case  when 
    exists ((select top (1)  1   from  [IRIB_Contract]..Resaneh where ConvertID = shabake1427 .T1427_CODE
 and  Path like N'/1/%'  ) )   
 then     1 else
  
 0 end  end   as noeaghahi,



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
  
  
  ) TarefehAgahiGuid  ,
  case    T1454_GROUP when '3' then 
  'EEA585D9-92A0-4482-ABEB-B5AF7C17EC63'
  when '1' then N'10B4C791-FAE6-4735-9F67-C501D7EB93CF' 
  when '2' then N'A78F4E9A-FF84-4745-984C-BF204AD7DB45' 
  end   GroupGuid 
  
  --TabageAsnafGuid
  ,P051.ENT_1454.T1454_GROUP 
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
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE)  as resane 
 
   ,
(SELECT        TOP (1) guid
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE) 
as resaneguid 
 
 
 , (SELECT        Name
FROM            IRIB_Contract.dbo.Barname where barname1449.T1449_SER = ConvertID
and  ResanehGUID = (SELECT        TOP (1) GUID
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE)  )
as barnamename

,

 (SELECT        guid
FROM            IRIB_Contract.dbo.Barname where barname1449.T1449_SER = ConvertID
and  ResanehGUID = (SELECT        TOP (1) GUID
FROM            IRIB_Contract.dbo.Resaneh where ConvertID =shabake1427 . T1427_CODE)  )
as barnameguid
, 
(  select Name from  [IRIB_Contract]..  MahalPakhshAgahi
where IsDelete =0 and Gkey = T1453_SER ) MahalPakhshAgahi ,
  ((select top (1) Title  from  [IRIB_Contract]..Resaneh where ConvertID = shabake1427.T1427_CODE) 
+ '-' + N'داخلی' + '-' +(SELECT        TOP (1) Name
FROM            IRIB_Contract.dbo.AgahiModel where ConvertID = T1451_SER  ) )
as mahalpakhsh 
, 
(  select GUID from  [IRIB_Contract]..  MahalPakhshAgahi
where IsDelete =0 and Gkey = T1453_SER ) MahalPakhshAgahiGUID  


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
						 left JOIN
                         P051.ENT_3313 ON P051.ENT_1454.SOX_SER = P051.ENT_3313.SOX_SER 
						 
						 INNER JOIN  SENF   on 
						 P051.ENT_3313.T3313_SENF = SENF.CODE

--						 select * , 
						 
--						 (SELECT       count( 1 ) AS Expr1 
--FROM            P051.ENT_3313 where [T301_HEAD]  =P051.ENT_1413.[T301_HEAD]    ) from P051.ENT_1413

         ) as ffff ) as gg 
                       
	 where  exists ( SELECT        TOP (1) 1 AS Expr1
FROM            IRIB_Contract.dbo.TabageAsnaf AS a INNER JOIN
                         IRIB_Contract.dbo.Asnaf ON a.GUID = 
						 IRIB_Contract.dbo.Asnaf.TabageAsnafGuid
WHERE        (a.TarefeMahaneGuid = gg.TarefeMahaneGUID)
	 )
  ) aasss
			 