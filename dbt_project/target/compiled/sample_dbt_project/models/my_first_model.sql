select
  id,
  name,
  amount,
  amount * 1.0 as amount_float
from "airflow"."dbt_demo"."sample_seed"