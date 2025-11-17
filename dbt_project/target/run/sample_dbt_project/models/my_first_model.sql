
  create view "airflow"."dbt_demo"."my_first_model__dbt_tmp"
    
    
  as (
    select
  id,
  name,
  amount,
  amount * 1.0 as amount_float
from "airflow"."dbt_demo"."sample_seed"
  );