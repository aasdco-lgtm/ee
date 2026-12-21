 
 
 
--SELECT        GUID, Onvan, RozGabl, NahveMohasebe, Darasd, Etebar, Tasir,
--IsActive, Takhfif, StartDate, StartTime, EndDate, EndTime,
--Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, 
--LastModifiedByIP, Deleted, 
--                         DeletedBy, DeletedByIP, IsDelete
--FROM            IRIB_Contract.dbo.JarimeHazf


insert into IRIB_Contract.dbo.JarimeHazf
 SELECT       
 newid()  GUID,T1467_NAME  Onvan, T1467_DAYS RozGabl,
 4 NahveMohasebe,T1467_DARSAD Darasd, 0 Etebar,
  T1467_MODE Tasir, 1 IsActive, T1467_104504 Takhfif, 
  ASD_IdentityServer.dbo.ShamsitoMiladi(  T1467_BEGIN_DATE ) StartDate, 
  cast(T1467_BEGIN_TIME as time) StartTime, 
  ASD_IdentityServer.dbo.ShamsitoMiladi( T1467_END_DATE ) 
  EndDate, cast(T1467_END_TIME as time) EndTime, 
  Created, ConvertID, CreatedBy, CreatedByIP, LastModified, LastModifiedBy, LastModifiedByIP, Deleted, 
                         DeletedBy, DeletedByIP, IsDelete
 
FROM            P051.ENT_1467

cross apply 
(SELECT        top 1  '2026-12-15'  Created, T1467_SER  ConvertID, 
 '00000000-0000-0000-0000-000000000000' 
 CreatedBy, '' CreatedByIP, 
'2026-12-15' LastModified,  '00000000-0000-0000-0000-000000000000' 
LastModifiedBy, '' LastModifiedByIP, Null Deleted, 
                         Null DeletedBy, Null DeletedByIP,0 IsDelete
 ) T
