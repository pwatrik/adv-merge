{%- set yaml_metadata -%}
source_model: 'stg_raw_encounters'
derived_columns:
  record_source: "'seed.encounters'"
  load_datetime: current_timestamp
  effective_from: encounter_date
hashed_columns:
  encounter_hk: encounter_id
  patient_hk: patient_id
  encounter_patient_lk:
    - encounter_id
    - patient_id
  encounter_hashdiff:
    is_hashdiff: true
    columns:
      - encounter_date
      - encounter_type
      - diagnosis_code
      - provider_name
      - charge_amount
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
