select
  id,
  name,
  amount,
  amount * 1.0 as amount_float
from {{ ref('sample_seed') }}