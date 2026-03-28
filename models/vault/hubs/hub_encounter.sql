{{
  config(
    materialized='incremental',
    unique_key='encounter_hk'
  )
}}

{{
  automate_dv.hub(
    src_pk='encounter_hk',
    src_nk='encounter_id',
    src_ldts='load_datetime',
    src_source='record_source',
    source_model='stg_dv_encounters'
  )
}}
