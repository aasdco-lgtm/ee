

--SELECT        GUID, Name, PGroupGUID, GroupCode, Gkey, Path, [Level], Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
--FROM            IRIB_Contract.dbo.[Group]
--where PGroupGUID is null  AND IsDelete =0 
----union 
--select * from  [IRIB_Contract].. [Group]
--where PGroupGUID 
--in ( select a.GUID  from [IRIB_Contract].. [Group] a  where  PGroupGUID is null  )
--and IsDelete =0 
--UPDATE  [IRIB_Contract].. [Group] SET IsDelete =1  , CreatedByIP ='FOR US' 
--where  NOT PGroupGUID is null
--SELECT MAX(Gkey) FROM  [IRIB_Contract].. [Group]

 --INSERT INTO [IRIB_Contract].. [Group]
SELECT NEWID()  GUID, Name,NULL PGroupGUID,  0 GroupCode, 248 + ROW_NUMBER()OVER(ORDER BY CODE ) Gkey, 0  Path,0 [Level], 
Created,  CODE ConvertID, CreatedBy, CreatedByIP, LastModified, 
LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete

FROM (
SELECT        CODE, NAME, PARENTCODE_NEMAYESHI, CODE_NAMAYESHI, ISCHILD, PARENTCODE, USED, MAIN_PARENTCODE



FROM             ) AS A
 
 outer apply (


SELECT      TOP 1   GUID, NameSoudi, Gkey, '2026-12-08'  Created, ConvertID,'00000000-0000-0000-0000-000000000000'  CreatedBy, CreatedByIP,
 '2026-12-08'  LastModified,'00000000-0000-0000-0000-000000000000'  LastModifiedBy, LastModifiedByIP, NUlL  Deleted, NUlL DeletedBy,NUlL  DeletedByIP, 
 0 IsDelete, NUlL ZaribType_PazireshInfoGuid, NUlL Deactivated, NUlL DeactivatedBy, 
                        NUlL  DeactivatedByIP, 0 IsDeactivated,NUlL  MogyatType
FROM           [IRIB_Contract].. MogyatBox  ) B



--UPDATE       IRIB_Contract.dbo.[Group]
--SET                PGroupGUID = P.GUID
--FROM            SENF INNER JOIN
--                         IRIB_Contract.dbo.[Group] ON SENF.CODE = IRIB_Contract.dbo.[Group].ConvertID INNER JOIN
--                         IRIB_Contract.dbo.[Group] AS P ON SENF.PARENTCODE = P.ConvertID
--						 WHERE NOT IRIB_Contract.dbo.[Group].ConvertID IS NULL 

--SELECT        GUID, Name, PGroupGUID, GroupCode, Gkey, Path, [Level], Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
--FROM            IRIB_Contract.dbo.[Group]
--WHERE        (IsDelete = 0)

-- ;WITH GroupTree AS
--(
--    -- ریشه‌ها
--    SELECT
--        g.GUID,
--        CAST(
--            '/' + LTRIM(RTRIM(CONVERT(VARCHAR(100), g.Gkey))) + '/'
--            AS VARCHAR(MAX)
--        ) AS CalculatedPath,
--        1 AS CalculatedLevel
--    FROM IRIB_Contract.dbo.[Group] AS g
--    WHERE g.IsDelete = 0
--      AND g.PGroupGUID IS NULL

--    UNION ALL

--    -- فرزندان
--    SELECT
--        child.GUID,
--        CAST(
--            parent.CalculatedPath
--            + LTRIM(RTRIM(CONVERT(VARCHAR(100), child.Gkey)))
--            + '/'
--            AS VARCHAR(MAX)
--        ),
--        parent.CalculatedLevel + 1
--    FROM IRIB_Contract.dbo.[Group] AS child
--    INNER JOIN GroupTree AS parent
--        ON child.PGroupGUID = parent.GUID
--    WHERE child.IsDelete = 0
--)
--UPDATE g
--SET
--    g.[Path] = t.CalculatedPath,
--    g.[Level] = t.CalculatedLevel
--FROM IRIB_Contract.dbo.[Group] AS g 
--INNER JOIN GroupTree AS t
--    ON t.GUID = g.GUID
--OPTION (MAXRECURSION 32767);

 
 
 select * from  [IRIB_Contract]..[Group] where IsDelete =0 
 
 