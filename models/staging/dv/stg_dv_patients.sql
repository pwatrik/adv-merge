{%- set yaml_metadata -%}
source_model: 'stg_raw_patients'
derived_columns:
  record_source: "'seed.patients'"
  load_datetime: effective_date
  effective_from: effective_date
hashed_columns:
  patient_hk: patient_id
  patient_hashdiff_v1:
    is_hashdiff: true
    columns:
      - first_name
      - last_name
      - dob
      - gender
      - city
      - state
  patient_hashdiff_v2:
    is_hashdiff: true
    columns:
      - first_name
      - last_name
      - dob
      - gender
      - city
      - state
      - sourced_market
{%- endset -%}

{% set metadata_dict = fromyaml(yaml_metadata) %}

{{
  automate_dv.stage(
    include_source_columns=true,
    source_model=metadata_dict['source_model'],
    derived_columns=metadata_dict['derived_columns'],
    hashed_columns=metadata_dict['hashed_columns']
  )
}}
