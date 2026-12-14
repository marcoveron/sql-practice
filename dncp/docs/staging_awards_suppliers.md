# staging.award_suppliers

## Purpose

A clean version of `raw.awards_suppliers`: which supplier (company) won each award.
It only renames and trims columns; no rows are deleted.

## Grain and primary key

One row = one supplier of one award within one contracting process.
Primary key: `(supplier_id, award_id, ocid)`.
Most awards have one supplier; a few have more than one (consortiums).

## Columns

| source column | keep? | target name | type | transformation |
| --- | --- | --- | --- | --- |
| id | yes | supplier_id | text | none (Paraguayan tax id, e.g. `PY-RUC-80000519-8`) |
| name | yes | supplier_name | text | trim spaces |
| awards_id | yes | award_id | text | none; FK to staging.awards together with ocid |
| main_ocid | yes | ocid | text | none |
| main_id | no | | | redundant with ocid |

## Business rules

- Never sum award amounts after joining with this table: awards with more than one
  supplier would be counted twice. Sum amounts in `staging.awards` first, or
  split them explicitly.
- A supplier is identified by `supplier_id`, not by name.

## Known data issues / future work

- 1,325 of 16,549 names have extra spaces at the start or end → trimmed.
- 3,143 distinct suppliers; 1 `supplier_id` appears with two different names.
