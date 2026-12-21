--SELECT  DISTINCT  REPLACE( T1455_NAME ,'' FROM  [P051].[ENT_1455_NEW]

 --1  صعودی
 --2 نزولسی 
 --3 شناور 
 --4 تقدیم برنامه 
-- INSERT INTO   [IRIB_Contract].. MogyatBox 
-- SELECT NEWID()  GUID,
-- TextPart   NameSoudi,100 + ROW_NUMBER()OVER(ORDER BY  (SELECt NULL)) Gkey, 
-- Created, 0 ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, 
-- LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete,
--   CaSE WHEN   TextPart LIKE N'%آرم%' OR  TextPart LIKE N'%ارم%'
-- THEN N'd22a9e25-021b-402c-a6a2-2b3966c1e065' eLSE N'a7eac06d-348e-43ec-bd66-182937d67306' END   ZaribType_PazireshInfoGuid, Deactivated, DeactivatedBy, 
--                         DeactivatedByIP, IsDeactivated,
--						 CaSE WHEN   TextPart LIKE N'%شناور%' THEN 3 ELSE   
--						 CASE WHEN  TextPart LIKE N'%تقد%' THEN 4 ELSE 1 END 
--						 END  MogyatType   FROM ( 
-- SELECT DISTINCT
--    x.TextPart
--FROM [P051].[ENT_1455_NEW] AS t
--CROSS APPLY (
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
--) AS x ) A 

--OuTER APPLY 
--(

--SELECT      TOP 1   GUID, NameSoudi, Gkey, '2026-12-08'  Created, ConvertID,'00000000-0000-0000-0000-000000000000'  CreatedBy, CreatedByIP,
-- '2026-12-08'  LastModified,'00000000-0000-0000-0000-000000000000'  LastModifiedBy, LastModifiedByIP, NUlL  Deleted, NUlL DeletedBy,NUlL  DeletedByIP, 
-- 0 IsDelete, NUlL ZaribType_PazireshInfoGuid, NUlL Deactivated, NUlL DeactivatedBy, 
--                        NUlL  DeactivatedByIP, 0 IsDeactivated,NUlL  MogyatType
--FROM           [IRIB_Contract].. MogyatBox  ) B

 






 --INSERT INTO    [IRIB_Contract]..ZaribMogyatBox
  SELECT NEWID()   GUID, ( SeLECT  GUID FROM [IRIB_Contract].. MogyatBox  WHERE NameSoudi = A.TextPart
  aND IsDelete =0 AND ConvertID =0) MogyatBoxGUID, 
    [T1455_COST] Zarib, Created, ConvertID, CreatedBy,
  
  CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete


   FROM ( 
 SELECT  DISTINCT 
    x.TextPart ,  [T1455_ORD] ,[T1455_COST]
FROM [P051].[ENT_1455_NEW] AS t
CROSS APPLY (
    SELECT TextPart =
        (
            SELECT SUBSTRING(t.T1455_NAME, n.Number, 1) AS [text()]
            FROM (
                SELECT TOP (LEN(t.T1455_NAME))
                   ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS Number
                FROM sys.all_objects
            ) AS n
            WHERE SUBSTRING(t.T1455_NAME, n.Number, 1) NOT LIKE N'[0-9]'
            ORDER BY n.Number
            FOR XML PATH(''), TYPE
        ).value('.', 'NVARCHAR(MAX)')
) AS x ) A 

OuTER APPLY 
(

SELECT      TOP 1   GUID, NameSoudi, Gkey, '2026-12-08'  Created, ConvertID,'00000000-0000-0000-0000-000000000000'  CreatedBy, CreatedByIP,
 '2026-12-08'  LastModified,'00000000-0000-0000-0000-000000000000'  LastModifiedBy, LastModifiedByIP, NUlL  Deleted, NUlL DeletedBy,NUlL  DeletedByIP, 
 0 IsDelete, NUlL ZaribType_PazireshInfoGuid, NUlL Deactivated, NUlL DeactivatedBy, 
                        NUlL  DeactivatedByIP, 0 IsDeactivated,NUlL  MogyatType
FROM           [IRIB_Contract].. MogyatBox  ) B

ORDER BY TextPart, [T1455_COST] 