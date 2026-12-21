--select * from  [IRIB_Contract]..SefareshAgahi 
 
 
 --select * from  [IRIB_Contract]..Status where CatStatusGUID='41E53180-FBF8-4E95-8E94-816E4CB1069C'
 --delete  [IRIB_Contract]..BargeSefaresh  where 
 --not ConvertID is null and Created='2026-12-15' 

 insert into   [IRIB_Contract]..BargeSefaresh 
 

 select   GUID, ShomareBarge, GarardadHamkariGUID, CountAgahi, SendDate,
'4363E7A9-79EB-4511-B0A7-1A3FC12A9193' StatusGUID, 
OrgSenderGUID, Created, ConvertID, CreatedBy, CreatedByIP, 
 LastModified, LastModifiedBy, LastModifiedByIP, Deleted, DeletedBy, 
                         DeletedByIP, IsDelete, 
						 SendedUserGuid, IsHazfJaygozini, ShomareBargeMovaghat
from (
select  newid() GUID,T1430_SER  ShomareBarge
 ,
( SELECT       top 1  GarardadHamkari.guid
FROM            IRIB_Contract.dbo.GarardadHamkari
   where [ShomarehGarardad]= ( select  T805_NO  from               P051.NENT_805 
where    P051.NENT_805 .T805_SER = P051.ENT_1430. T805_SER  ) 
)  GarardadHamkariGUID, 

 0  CountAgahi,  [ASD_IdentityServer].dbo.ShamsitoMiladi( T1430_DATE ) SendDate,'' StatusGUID,  
 
   (SELECT       top 1 c. OrgHamkarGUID 
FROM            IRIB_Contract.dbo.GarardadHamkari c
   where [ShomarehGarardad]= ( select  T805_NO  from               P051.NENT_805 
where    P051.NENT_805 .T805_SER = P051.ENT_1430. T805_SER  ) ) OrgSenderGUID, 
'2026-12-15'  Created, T805_SER  ConvertID, 
 '00000000-0000-0000-0000-000000000000' 
 CreatedBy, 'convert aa' CreatedByIP, 
'2026-12-15' LastModified,  '00000000-0000-0000-0000-000000000000' 
LastModifiedBy, '' LastModifiedByIP, Null Deleted, 
                         Null DeletedBy, Null DeletedByIP,0 IsDelete , 
						Null SendedUserGuid,Null IsHazfJaygozini, 
					Null 	 ShomareBargeMovaghat 
						 
						 FROM            P051.ENT_1430

where 
 
 exists ( 
select     b . T805_NO
from [P051].[NENT_805]  b
JOIN [P051].NENt_805_m A on A.t805_serr  = b.t805_ser
where  b.T805_SER =P051.ENT_1430. T805_SER
)
  
)
--cross apply 
--(SELECT        top 1  '2026-12-15'  Created, T805_SER  ConvertID, 
-- '00000000-0000-0000-0000-000000000000' 
-- CreatedBy, '' CreatedByIP, 
--'2026-12-15' LastModified,  '00000000-0000-0000-0000-000000000000' 
--LastModifiedBy, '' LastModifiedByIP, Null Deleted, 
--                         Null DeletedBy, Null DeletedByIP,0 IsDelete
-- ) T

 T 
-- where   not exists   ( 
--select  1  from   [IRIB_Contract]..BargeSefaresh  a 
--where  a.ShomareBarge  = t.ShomareBarge )



 