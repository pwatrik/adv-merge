select
  cast(patient_id as varchar) as patient_id,
  cast(first_name as varchar) as first_name,
  cast(last_name as varchar) as last_name,
  cast(dob as date) as dob,
  cast(gender as varchar) as gender,
  cast(city as varchar) as city,
  cast(state as varchar) as state,
  cast(effective_date as date) as effective_date,
  cast(sourced_market as integer) as sourced_market
from {{ ref('patients') }}
