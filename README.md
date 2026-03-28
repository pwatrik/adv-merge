# adv-merge dbt + Data Vault Example

This is a simple dbt project using DuckDB and `automate_dv` to build a small Data Vault from generated healthcare seed data.

## What is Included

- Seed data:
  - `patients`
  - `encounters`
- Raw staging models:
  - `stg_raw_patients`
  - `stg_raw_encounters`
- `automate_dv` stage models:
  - `stg_dv_patients`
  - `stg_dv_encounters`
- Vault models:
  - Hubs: `hub_patient`, `hub_encounter`
  - Link: `link_encounter_patient`
  - Satellites: `sat_patient_details`, `sat_encounter_details`
- Marts:
  - `dim_patients`
  - `fact_encounters`

## Local DuckDB Profile

Create `%USERPROFILE%/.dbt/profiles.yml`:

```yaml
adv_merge:
  target: dev
  outputs:
    dev:
      type: duckdb
      path: adv_merge.duckdb
      threads: 4
```

## Run

```bash
dbt deps
dbt seed
dbt run
```

Or build all with tests:

```bash
dbt build
```
