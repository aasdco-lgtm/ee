--SELECT        GUID, AgahiBoxGUID, ZaribMogyatBoxGUID, MablaghNahaii, StartTime, ResanehGUID, PakhshDate, TarefehAgahiGUID, MahalPakhshAgahiGUID, OrglocationSahebGUID, OrglocationHamkarGUID, GarardadHamkariGUID, 
--                         SefareshTime, PGUID, ShomareSefaresh, IsOrginal, MablaghTarefeh, StatusGUID, CreatedOrglocationGUID, AgahiModelGUID, FileAgahiGUID, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, 
--                         LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete, DarsadMogyat, ZaribMogyat, IsSenf, AgahiGUID, BrandGUID, DarsadTarefe, TabageTarefe, PazireshInfoGUID, BargeSefareshGUID, FinalMogyatBox, ArmEbtedaii, 
--                         UcDoneStatusGUID, WFStatusActionKey, WFStatusName, StatusMaliGuid, TashvigiType_PazireshInfoGuid, SanadGuid, NoeSefaresh_PazireshInfoGUID, VolehGuid, Locked
--FROM            IRIB_Contract.dbo.SefareshAgahi

--select * , ( select    guid  from  IRIB_Contract.dbo.ZaribMogyatBox c  where 
--   c.MogyatBoxGUID = v.MogyatBoxGUID and Zarib=v.T1455_COST 
--   and IsDelete =0 ) ZaribMogyatBoxGUID  from (
 --select  [AgahiBoxCode] , count(1) a  from  IRIB_Contract.dbo.AgahiBox
 --where  IsDelete =0 
 --group by  [AgahiBoxCode] 
 --having count(1)>1 
 
 --select * from  IRIB_Contract.dbo.box where guid='E379E3C1-1325-4FDA-9FE0-61434F131F91'
 --or  guid='6E7DFC0B-2964-466B-B82E-91D93BBDD378'




 select  newid() GUID, AgahiBoxGUID,
 --ZaribMogyatBoxGUID, MablaghNahaii, 
 StartTime, ResanehGUID,
   [Date]   PakhshDate, 
   --TarefehAgahiGUID, 
   MahalPakhshAgahiGUID,
   --OrglocationSahebGUID, OrglocationHamkarGUID, 
   GarardadHamkariGUID 
   -- , SefareshTime, PGUID, ShomareSefaresh, IsOrginal, 
	-- MablaghTarefeh, 
						 StatusGUID, 
						 --CreatedOrglocationGUID, AgahiModelGUID, FileAgahiGUID, 
						 Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, 
                         LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
						-- , DarsadMogyat, ZaribMogyat, IsSenf, AgahiGUID, BrandGUID,
						-- DarsadTarefe, TabageTarefe, PazireshInfoGUID,
						 BargeSefareshGUID
						 --, FinalMogyatBox, ArmEbtedaii, 
                        -- UcDoneStatusGUID, WFStatusActionKey,
						-- WFStatusName, StatusMaliGuid,
						-- TashvigiType_PazireshInfoGuid, SanadGuid, 
						-- NoeSefaresh_PazireshInfoGUID, VolehGuid, Locked 
						 from (


SELECT    distinct  GarardadHamkariGUID,

						   MahalPakhshAgahiGUID, AgahiBox.guid  AgahiBoxGUID,   Y.T1455_SER, Y.SeryaleaBargheAghahi, Y.seryalsefaresh, Y.seryaleagahi, Y.BoxGUID, Box_2.GUID, Box_2.ResanehGUID, Box_2.Date, Box_2.StartTime, Box_2.Barchasb, Box_2.BarnameGUID, Box_2.StatusGUID, 
                         Box_2.Created, Box_2.ConvertID, Box_2.CreatedBy, Box_2.CreatedByIP, Box_2.LastModified, Box_2.LastModifiedBy, Box_2.LastModifiedByIP, Box_2.Deleted, Box_2.DeletedBy, Box_2.DeletedByIP, Box_2.IsDelete, 
                         Box_2.BarnameTypePazireshInfoGUID, Box_2.ManePakhsh, Box_2.StatusBeforeTagvimGUID, Box_2.TagvimManePaziresh, Box_2.BarnameBarchasbGUID
FROM            (SELECT        TOP (200)  

( SELECT       top 1  GarardadHamkari.guid
FROM            IRIB_Contract.dbo.GarardadHamkari
   where [ShomarehGarardad]= ( select  T805_NO  from               P051.NENT_805 
where    P051.NENT_805 .T805_SER = sefaresh1430. T805_SER  ) 
) GarardadHamkariGUID ,
(select  top 1 a.guid from  [IRIB_Contract]..BargeSefaresh  a 
						   where  a.ShomareBarge = T1430_SER ) BargeSefareshGUID  , T1453_SER  ,B_TIME, tabaghebox1454.SOX_SER,  sefaresh1430.T1455_SER, sefaresh1430.T1430_PAGE_SER AS SeryaleaBargheAghahi, sefaresh1430.T1430_SER AS seryalsefaresh, sefaresh1430.T1424_SER AS seryaleagahi, ISNULL
                                                        ((SELECT        TOP (1) GUID
                                                            FROM            IRIB_Contract.dbo.Box
                                                            WHERE        (REPLACE(ConvertID, '1405_', '') = CAST(P051.ENT_1425.PROG_SER AS nvarchar(60))) AND (LastModifiedByIP = 'DATA CONVERT*')),
                                                        (SELECT        TOP (1) GUID
                                                          FROM            IRIB_Contract.dbo.Box AS Box_1
                                                          WHERE        (REPLACE(ConvertID, '1405_', '') = CAST(P051.ENT_1425.PROG_SER AS nvarchar(60))))) AS BoxGUID
                          FROM            P051.ENT_1454 AS tabaghebox1454 INNER JOIN
                                                    P051.ENT_1430 AS sefaresh1430 
													ON tabaghebox1454.T1454_SER =
													sefaresh1430.T1454_SER AND tabaghebox1454.SOX_SER = sefaresh1430.SOX_SER INNER JOIN
                                                    P051.ENT_1425 ON tabaghebox1454.SOX_SER 
													= P051.ENT_1425.SOX_SER) AS Y INNER JOIN
                         IRIB_Contract.dbo.Box AS Box_2 ON Y.BoxGUID = Box_2.GUID 
						 inner join  IRIB_Contract.dbo.AgahiBox  on 
						  AgahiBox. [AgahiBoxCode]= y.SOX_SER   and AgahiBox.BoxGUID = Box_2.GUID 
						  and  [MahalPakhshAgahiGUID]= 
						  (select top 1 GUID from  [IRIB_Contract].. MahalPakhshAgahi where gkey =   
  T1453_SER  ) and  cast(B_TIME  as time)= AgahiBox.[StartTime]  

  ) T						   
		order by seryalsefaresh				 
--outer apply
--(   SELECT    [T1455_COST] ,( SeLECT  GUID FROM [IRIB_Contract].. MogyatBox 
--   WHERE NameSoudi = A.TextPart
--  aND IsDelete =0 AND ConvertID =0) MogyatBoxGUID 
   
--    FROM ( 
-- SELECT DISTINCT x.TextPart, T1455_ORD, T1455_COST, T1455_SER
--FROM            P051.ENT_1455_NEW AS t
--outer APPLY (
--    SELECT TextPart =
--        (
--            SELECT SUBSTRING(t.T1455_NAME, n.Number, 1) AS [text()]
--            FROM (
--                SELECT TOP (LEN(t.T1455_NAME))
--                   ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
--                FROM sys.all_objects
--            ) AS n
--            WHERE SUBSTRING(t.T1455_NAME, n.Number, 1) NOT LIKE N'[0-9]'
--            ORDER BY n.Number
--            FOR XML PATH(''), TYPE
--        ).value('.', 'NVARCHAR(MAX)')
--) AS x ) A  where a.T1455_SER=   T.T1455_SER   )    
-- v
 