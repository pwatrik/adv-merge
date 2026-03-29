{{
  config(
    materialized='view'
  )
}}

{{
  merge_satellite_precedence(
    low_relation='sat_patient_details_v1',
    high_relation='sat_patient_details_v2',
    key_columns=['patient_hk', 'load_datetime', 'effective_from'],
    shared_columns=[
      'first_name',
      'last_name',
      'dob',
      'gender',
      'city',
      'state',
      'effective_date',
      'record_source'
    ],
    high_only_columns=['patient_hashdiff_v2', 'sourced_market']
  )
}}
