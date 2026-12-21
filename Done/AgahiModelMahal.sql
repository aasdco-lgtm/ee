
--'INSERT INTO [dbo].[AgahiModelMahal]

--select * from p051.ENT_1453   
-- select * from [IRIB_Contract] ..[AgahiModelMahal]
    --select * from  [IRIB_Contract] ..AgahiModel
	   -- select * from   p051.ENT_1451
	  insert into    [IRIB_Contract] .. [AgahiModelMahal]
	select * from (
 select  
            newid() as [GUID]
          
		  ,(select GUID from [IRIB_Contract] ..AgahiModel
		     where AgahiCode =   T1451_SER   )
			 [AgahiModelGUID] 
           ,(select GUID from [IRIB_Contract] .. 
		   MahalPakhshAgahi where gkey = T1453_SER ) [MahalPakhshAgahiGUID]
           , '2026-08-31' [Created] 
           , ''[ConvertID] 
           , '00000000-0000-0000-0000-000000000000'[CreatedBy] 
           , 'DATA CONVERT' [CreatedByIP]
           , '2026-08-31' [LastModified]
           
           , '00000000-0000-0000-0000-000000000000'  v
           , 'DATA CONVERT' [LastModifiedByIP]
           , NULL [Deleted]
           , NULL [DeletedBy]
           , NULL [DeletedByIP]
           , 0 [IsDelete]  
from p051.ENT_1453   
) as dd
where not exists( select top 1 1 from [IRIB_Contract] .. [AgahiModelMahal] c
  where c.MahalPakhshAgahiGUID = dd.MahalPakhshAgahiGUID 
  and c.AgahiModelGUID= dd.AgahiModelGUID  )
  and not ( AgahiModelGUID is null  or MahalPakhshAgahiGUID is null )

