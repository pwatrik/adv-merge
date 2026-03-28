{{
  config(
    materialized='incremental',
    unique_key='encounter_hk || load_datetime'
  )
}}

{{
  automate_dv.sat(
    src_pk='encounter_hk',
    src_hashdiff='encounter_hashdiff',
    src_payload=['encounter_date', 'encounter_type', 'diagnosis_code', 'provider_name', 'charge_amount'],
    src_eff='effective_from',
    src_ldts='load_datetime',
    src_source='record_source',
    source_model='stg_dv_encounters'
  )
}}
