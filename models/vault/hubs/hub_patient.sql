{{
  config(
    materialized='incremental',
    unique_key='patient_hk'
  )
}}

{{
  automate_dv.hub(
    src_pk='patient_hk',
    src_nk='patient_id',
    src_ldts='load_datetime',
    src_source='record_source',
    source_model='stg_dv_patients'
  )
}}
