# adv-merge dbt + Data Vault Example

This project demonstrates a practical pattern for handling satellite payload changes over time and merging versioned satellites back into a stable canonical model.

It uses DuckDB and `automate_dv` to build a small Data Vault from generated healthcare seed data, then shows how to:

- version a satellite when the payload column list changes
- keep versioned raw satellites as internal models
- expose a canonical Business Vault satellite with the original unversioned model name
- preserve downstream dbt refs while applying v2-over-v1 precedence logic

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
  - Raw Satellites: `sat_patient_details_v1`, `sat_patient_details_v2`, `sat_encounter_details`
  - Business Vault canonical satellite: `sat_patient_details` (merged from v1/v2)
- Marts:
  - `dim_patients`
  - `fact_encounters`

## Merge Rules

The canonical Business Vault model `sat_patient_details` is built by merging `sat_patient_details_v1` and `sat_patient_details_v2` with explicit precedence rules:

1. Join keys: `patient_hk`, `load_datetime`, `effective_from`.
2. If both versions have the same key tuple, `v2` is authoritative.
3. Shared descriptive columns use `coalesce(v2_col, v1_col)` so `v2` values win when present.
4. `v1` is fallback when no matching `v2` row exists.
5. `v2`-only columns (for example `sourced_market`) are populated only when present in `v2`; they are `null` for `v1`-only rows.

This keeps downstream refs stable (`ref('sat_patient_details')`) while allowing raw satellite versions to evolve internally.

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
