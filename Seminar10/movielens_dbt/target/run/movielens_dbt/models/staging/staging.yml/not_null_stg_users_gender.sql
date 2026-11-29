
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select gender
from "movielens"."public"."stg_users"
where gender is null



  
  
      
    ) dbt_internal_test