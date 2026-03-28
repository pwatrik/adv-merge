{{
  config(
    materialized='incremental',
    unique_key='encounter_patient_lk'
  )
}}

{{
  automate_dv.link(
    src_pk='encounter_patient_lk',
    src_fk=['encounter_hk', 'patient_hk'],
    src_ldts='load_datetime',
    src_source='record_source',
    source_model='stg_dv_encounters'
  )
}}
