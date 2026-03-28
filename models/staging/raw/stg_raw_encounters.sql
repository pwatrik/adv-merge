select
  cast(encounter_id as varchar) as encounter_id,
  cast(patient_id as varchar) as patient_id,
  cast(encounter_date as date) as encounter_date,
  cast(encounter_type as varchar) as encounter_type,
  cast(diagnosis_code as varchar) as diagnosis_code,
  cast(provider_name as varchar) as provider_name,
  cast(charge_amount as decimal(12,2)) as charge_amount
from {{ ref('encounters') }}
