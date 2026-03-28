{{
  config(
    materialized='incremental',
    unique_key='patient_hk || load_datetime'
  )
}}

{{
  automate_dv.sat(
    src_pk='patient_hk',
    src_hashdiff='patient_hashdiff_v2',
    src_payload=['first_name', 'last_name', 'dob', 'gender', 'city', 'state', 'effective_date', 'sourced_market'],
    src_eff='effective_from',
    src_ldts='load_datetime',
    src_source='record_source',
    source_model='stg_dv_patients'
  )
}}
