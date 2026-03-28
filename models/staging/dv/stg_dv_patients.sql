{%- set yaml_metadata -%}
source_model: 'stg_raw_patients'
derived_columns:
  record_source: "'seed.patients'"
  load_datetime: current_timestamp
  effective_from: current_timestamp
hashed_columns:
  patient_hk: patient_id
  patient_hashdiff:
    is_hashdiff: true
    columns:
      - first_name
      - last_name
      - dob
      - gender
      - city
      - state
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
