with latest_encounter_sat as (
  select *
  from (
    select
      encounter_hk,
      encounter_date,
      encounter_type,
      diagnosis_code,
      provider_name,
      charge_amount,
      load_datetime,
      row_number() over (partition by encounter_hk order by load_datetime desc) as rn
    from {{ ref('sat_encounter_details') }}
  ) x
  where rn = 1
)

select
  he.encounter_hk as encounter_key,
  hp.patient_hk as patient_key,
  he.encounter_id,
  hp.patient_id,
  s.encounter_date,
  s.encounter_type,
  s.diagnosis_code,
  s.provider_name,
  s.charge_amount,
  s.load_datetime as current_record_loaded_at
from {{ ref('hub_encounter') }} he
left join {{ ref('link_encounter_patient') }} lep
  on he.encounter_hk = lep.encounter_hk
left join {{ ref('hub_patient') }} hp
  on lep.patient_hk = hp.patient_hk
left join latest_encounter_sat s
  on he.encounter_hk = s.encounter_hk
