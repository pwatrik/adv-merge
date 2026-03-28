with latest_patient_sat as (
  select *
  from (
    select
      patient_hk,
      first_name,
      last_name,
      dob,
      gender,
      city,
      state,
      sourced_market,
      load_datetime,
      row_number() over (partition by patient_hk order by load_datetime desc) as rn
    from {{ ref('sat_patient_details_v2') }}
  ) x
  where rn = 1
)

select
  h.patient_hk as patient_key,
  h.patient_id,
  s.first_name,
  s.last_name,
  s.dob,
  s.gender,
  s.city,
  s.state,
  s.sourced_market,
  s.load_datetime as current_record_loaded_at
from {{ ref('hub_patient') }} h
left join latest_patient_sat s
  on h.patient_hk = s.patient_hk
