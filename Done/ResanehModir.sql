 
 --delete IRIB_Contract.dbo.ResanehModir where IsDelete =0 
 --select * from IRIB_Contract.dbo.ResanehModir 


-- insert into IRIB_Contract.dbo.ResanehModir 
 
--SELECT  
 
--newid() , (select GUID   from   IRIB_Contract.dbo.Resaneh 
--where  ConvertID = [T1427_CODE] 
--and  IsDelete =0 )
--ResanehGUID  , 
--T1427_CHANEL_BOSS  Modir , NUll FromDate , Null ToDate  ,
--2 Type , 
 
 
-- Created, ConvertID, CreatedBy, CreatedByIP, LastModified, 
 
-- LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
  
--FROM            P051.[1427]
 
-- cross apply ( 

--SELECT  top 1       GUID, ResanehGUID, Modir, FromDate, ToDate,
-- Type, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, 
-- LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP,0 IsDelete
--FROM            IRIB_Contract.dbo.ResanehModir ) Y

--where not T1427_CHANEL_BOSS is null 

 
 

 --insert into IRIB_Contract.dbo.ResanehModir 
--SELECT  
----  (select title   from   IRIB_Contract.dbo.Resaneh 
----where  ConvertID = [T1427_CODE] 
----and  IsDelete =0 )
----ResanehGUID ,



--newid() , (select GUID   from   IRIB_Contract.dbo.Resaneh 
--where  ConvertID = [T1427_CODE] 
--and  IsDelete =0 )
--ResanehGUID  , 
--T1427_NETWORK_BOSS  Modir , NUll FromDate , Null ToDate  ,
--1 Type , 
 
 
-- Created, ConvertID, CreatedBy, CreatedByIP, LastModified, 
 
-- LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP, IsDelete
  
--FROM            P051.[1427]
 
-- cross apply ( 

--SELECT  top 1       GUID, ResanehGUID, Modir, FromDate, ToDate,
-- Type, Created, ConvertID, CreatedBy, CreatedByIP, LastModified, 
-- LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, DeletedByIP,0 IsDelete
--FROM            IRIB_Contract.dbo.ResanehModir ) Y

--where not T1427_NETWORK_BOSS is null 



