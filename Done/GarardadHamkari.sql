    
--select top 1 * from   IRIB_Contract.dbo.GarardadHamkari

 --insert into   IRIB_Contract.dbo.GarardadHamkari

select  GUID, OrgSahebGUID, OrgHamkarGUID, Name, Budge, ShomarehGarardad, StartDate, EndDate, StatusGUID, ResanehGUID, GarardadTypeGUID, Descr, PardakhtTypeGUID, DoTarafeh, TipGarardadGUID, DescFaskh, Created, 
                         ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, PGarardadGUID, UcDoneStatusGUID, WFStatusActionKey, WFStatusName, ShomareDarkhast, 
                         DateFaskh, DoTarafehHamkar, NahvePakhshGUID, TakhfifRyali, VazyatHamkarGUID, DarsadEzafePakhsh, MalyatBudge, GarardadFileGdocGUID, CreateOrglocationGUID, Mablagh_Tashvigi, AvalinChekDate, 
                         DarsadPishPardakht, PardakhtModelChekGuid, TedadAgsat, ModdatGarardad, DarsadKarmozd, Rd_Mablagh_Tashvigi, Rd_Sanieh_Tashvigi, Rd_Tedad_Tashvigi, Tv_Sanieh_Tashvigi, Tv_Tedad_Tashvigi, WFDesc,
						 null SendMali, 
                         null BedBes, null EstelamMaliDesc,null  KarshenasMaliUserGuid
						 from (
SELECT   
           NEWID()GUID
           ,[OrgSahebGUID] = (select top 1  guid from ASD_IdentityServer..orglocation 
		   where convertid =  
		   (select top 1  n from    
		   (select C."""T301_P_CD""" as n ,ROW_NUMBER()over(order by  created desc ) radif from  NENT_301  
		   C where C."""T301_HEAD""" = b.T802_COde) a  where  radif <= 1))
		  
           ,[OrgHamkarGUID] = 
		   (select  top 1 guid from ASD_IdentityServer..orglocation where convertid = 
		   (select  top 1 n from (select  C."""T301_P_CD""" as n ,  ROW_NUMBER()over(order by  created desc )radif 
		    from  NENT_301  C where C."""T301_HEAD""" = b.T301_HEAD) t where radif <= 1))

           ,[Name] = b.T805_DESC  
           ,[Budge] = cast(b.T805_LIM as varchar(20))  
           ,[ShomarehGarardad] = b.T805_NO  

           -- ایمن‌سازی تبدیل تاریخ شروع
           ,[StartDate] = ASD_IdentityServer.dbo.ShamsitoMiladi((select case when len(b.T805_AZ) =8  then  left(b.T805_AZ,4) +'/'+
		    substring(b.T805_AZ,5,2) + '/'+ right(b.T805_AZ,2) else NULL end) 
			)
			
		   
		    


		   --CASE 
     --                       WHEN TRY_CAST(b.T805_AZ AS INT) IS NOT NULL AND LEN(CAST(b.T805_AZ AS VARCHAR)) >= 6 
     --                       THEN ASD_IdentityServer.dbo.ShamsitoMiladi(b.T805_AZ) 
     --                       ELSE NULL 
     --                     End

           -- ایمن‌سازی تبدیل تاریخ پایان
           ,[EndDate] =ASD_IdentityServer.dbo.ShamsitoMiladi(
		   (select case when len(b.T805_TA) =8  then  left(b.T805_TA,4) +'/'+
		    substring(b.T805_TA,5,2) + '/'+ right(b.T805_TA,2) else NULL end 
			))
			
			
		   
		   --CASE 
     --                       WHEN TRY_CAST(b.T805_TA AS INT) IS NOT NULL AND LEN(CAST(b.T805_TA AS VARCHAR)) >= 6 
     --                       THEN ASD_IdentityServer.dbo.ShamsitoMiladi(b.T805_TA) 
     --                       ELSE NULL 
     --                     End

           ,[StatusGUID] ='979FB9FF-3B57-4042-B1EA-B10C9DDABFD4'
           ,[ResanehGUID] = (select top 1 resanehGUID from [IRIB_Contract]..nahvePakhsh where convertid = b.T1461_CODE)
           ,[GarardadTypeGUID] = case 
                                    when b.T805_mahiat = 28 then '522C2EE5-C191-47D1-BA06-D6BAC3893465' 
                                    when b.T805_mahiat = 26 then '18BF08EA-FC90-4E46-9153-52AEA61382E9' 
                                    else  NULL   
                                 end   
           ,[Descr] = case when b.T805_COMMENT is null then '' else b.T805_COMMENT end  
           ,[PardakhtTypeGUID] = case when b.T805_PARDAKHT_TYPE = 0 then '0241DDAF-9A29-48C4-870D-321AC0D8C2C5'
                                      when b.T805_PARDAKHT_TYPE = 1 then '0D38D7CB-FD25-44E3-A0F2-CAB301C3EDEE' 
                                      when b.T805_PARDAKHT_TYPE = 2 then 'A1F42437-7EE8-4076-8D56-315AF6A8045A' 
                                      when b.T805_PARDAKHT_TYPE = 3 then '8E1693CC-8A44-413C-B9AD-C89B7D111072' 
                                      when b.T805_PARDAKHT_TYPE = 4 then 'A9639BB0-E40F-44FC-9E9D-789A55B90DB3'
                                      when b.T805_PARDAKHT_TYPE = 5 then 'ED24EA8B-5318-4DD6-8094-835BE8BC1433' 
                                      when b.T805_PARDAKHT_TYPE = 6 then 'CF059438-70C2-4E7A-9E92-6DEFCD5DFAE9' 
                                      when b.T805_PARDAKHT_TYPE = 11 then 'D1950C2D-A048-4584-B114-34D7AC765E9D' 
                                      when b.T805_PARDAKHT_TYPE is NULL then  NULL 
                                 end 
                                             
           ,[DoTarafeh] = case when A.DOTAREFEH = 1 then '1' else '0' end  
           ,[TipGarardadGUID] = case 
                                    when b.T805_HOLDING is not null then 'EE933920-DB92-4CBB-A369-04F47ED32D66'
                                    when b.T805_MAHIAT = 26 then 'B6BBA3E-696C-47FA-8BC9-F48FFA701DEA'
                                    when A.DOTAREFEH = 1 then '9D44CF7F-78E3-4B09-9276-40595CB2F0AA'
                                    when A.DOTAREFEH = 0 then 'F18CC18B-2E9E-42AC-AE9D-045977D85045'
                                    else NULL 
                                end 
                                               
           ,[DescFaskh] = '', 
           Created = '2026-08-09'
           ,ConvertID = cast(b.T805_NO as varchar(30))  
           ,CreatedBy = '00000000-0000-0000-0000-000000000000'
           ,CreatedByIP = 'DATA CONVERT'
           ,LastModified = '2026-08-09'
           ,LastModifiedBy = '00000000-0000-0000-0000-000000000000'
           ,LastModifiedByIP = 'DATA CONVERT'
           ,Deleted = NULL
           ,DeletedBy = NULL
           ,DeletedByIP = NULL
           ,IsDelete = 0
           ,[PGarardadGUID] = NULL
           ,[UcDoneStatusGUID] = NULL
           ,[WFStatusActionKey] = 3
           ,[WFStatusName] = N'تایید و عقد قرارداد'
           ,[ShomareDarkhast] = A.T805_NO  
           ,[DateFaskh] = NULL
           ,[DoTarafehHamkar] = 0
           ,[NahvePakhshGUID] = (select top 1 guid from [IRIB_Contract]..nahvePakhsh where convertid = b.T1461_CODE)
           ,[TakhfifRyali] = 0
           ,[VazyatHamkarGUID] = case when A.DOTAREFEH = 1 then NULL
                                      when b.T301_HEAD is null then '228EDA28-A57F-40A3-B1C5-F6060FF91B98'
                                      else NULL end                                             
           ,[DarsadEzafePakhsh] = 0
           ,[MalyatBudge] = case when b.T805_DARSAD_MALIAT is null then NULL else cast(b.T805_DARSAD_MALIAT as varchar(20)) end  
           ,[GarardadFileGdocGUID] = NULL
           ,[CreateOrglocationGUID] = NULL
           ,[Mablagh_Tashvigi] = 0

           -- ایمن‌سازی تاریخ اولین حضور
           ,[AvalinChekDate] =  ASD_IdentityServer.dbo.ShamsitoMiladi(
		   
		  ( select case when len(dateaa) =8  then  left(dateaa,4) +'/'+
		    substring(dateaa,5,2) + '/'+ right(dateaa,2) else NULL end 
			from  (select      ((select top 1 n from (select C."""T301_FIRST_HOZOOR""" as n,
		  ROW_NUMBER()over(order by (select null)) 
		  radif from NENT_301 C where C."""T301_HEAD"""
		  = b.T802_COde)T where radif <= 1)) as dateaa) T))

			
			
		   --CASE       WHEN TRY_CAST((select top 1 n from (select C."""T301_FIRST_HOZOOR""" as n, ROW_NUMBER()over(order by (select null)) radif from NENT_301 C where C."""T301_HEAD""" = b.T802_COde)T where radif <= 1) AS INT) IS NOT NULL 
     --                            THEN ASD_IdentityServer.dbo.ShamsitoMiladi((select top 1 n from (select C."""T301_FIRST_HOZOOR""" as n, ROW_NUMBER()over(order by (select null)) radif from NENT_301 C where C."""T301_HEAD""" = b.T802_COde)T where radif <= 1))
     --                            ELSE NULL
     --                          END

           ,[DarsadPishPardakht] = cast (b.T805_RATE_PISH as varchar(20))  
           ,[PardakhtModelChekGuid] = 'CB1BE3D6-3905-477B-8829-4C0AED497348'
           ,[TedadAgsat] = b.T805_AGHSAT  
           ,[ModdatGarardad] = DateDiff(month, ASD_IdentityServer.dbo.ShamsitoMiladi(b.T805_AZ), ASD_IdentityServer.dbo.ShamsitoMiladi(b.T805_TA))
           ,[DarsadKarmozd] = case when b.T102071 is null then NULL else cast(b.T102071 as varchar(20)) end  
           ,[Rd_Mablagh_Tashvigi] = NULL
           ,[Rd_Sanieh_Tashvigi] = NULL
           ,[Rd_Tedad_Tashvigi] = NULL
           ,[Tv_Sanieh_Tashvigi] = NULL
           ,[Tv_Tedad_Tashvigi] = NULL
           ,[WFDesc] = ''
from [P051].[NENT_805] b
JOIN [P051].NENt_805_m A on A.t805_serr = b.t805_ser

where   not exists (  select 1 

from   [IRIB_Contract]..GarardadHamkari F where  
  F.ConvertID =b.T805_NO     ) ) as dd
  where  not OrgSahebGUID is null and  not OrgHamkarGUID is null 
 
