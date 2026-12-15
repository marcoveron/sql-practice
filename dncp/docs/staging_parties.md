# staging.parties

## Purpose

A clean version of `raw.parties`: every organization that takes part in a
contracting process (buyers, bidders, suppliers, enquirers), with its role(s),
entity type and location. Personal contact data is excluded.

## Grain and primary key

One row = one organization in one contracting process.
Primary key: `(party_id, ocid)`.
The same organization appears in many processes (7,011 distinct ids in 59,128 rows).

## Columns

| source column | keep? | target name | type | transformation |
| --- | --- | --- | --- | --- |
| id | yes | party_id | text | none (RUC for companies, DNCP code for public entities) |
| main_ocid | yes | ocid | text | none; FK to staging.main |
| name | yes | party_name | text | trim |
| roles | yes | roles | text | none (comma-separated list, order varies) |
| roles | derived | is_buyer | boolean | true if roles contains 'buyer' |
| roles | derived | is_tenderer | boolean | true if roles contains 'tenderer' |
| roles | derived | is_supplier | boolean | true if roles contains 'supplier' |
| details_level | yes | entity_level | text | none (only for public entities) |
| details_entitytype | yes | entity_type | text | none (only for public entities) |
| address_region | yes | region | text | none (Paraguayan department) |
| address_locality | yes | locality | text | trim |
| address_countryname | yes | country | text | none |
| contactpoint_* | no | | | personal data (PII): excluded on purpose |
| all other columns | no | | | not needed for analysis |

## Business rules

- No personal data (contact names, emails, phones) leaves the raw layer.
- Filter by role with the boolean columns, never with `roles = '...'`:
  the same roles appear in different orders ('supplier,tenderer,payee' vs
  'tenderer,supplier,payee').
- Win rate of a company = processes where `is_supplier` / processes where `is_tenderer`.

## Known data issues / future work

- 3,739 names have extra spaces → trimmed.
- 116 rows have no roles.
- Region is empty in 19,160 rows; `entity_level` only exists for public entities.

