# staging.main

## Purpose

A clean, typed version of `raw.main`: one contracting process (tender) with its
buyer, category, method, competition, estimated value and publication date.
Only 13 of the 52 raw columns are kept; the rest are not needed for analysis.

## Grain and primary key

One row = one contracting process.
Primary key: `ocid`.

## Columns

| source column | keep? | target name | type | transformation |
| --- | --- | --- | --- | --- |
| ocid | yes | ocid | text | none |
| tender_id | yes | tender_id | text | none (not unique, see issues) |
| tender_title | yes | title | text | trim |
| buyer_id | yes | buyer_id | text | none |
| buyer_name | yes | buyer_name | text | trim |
| tender_mainprocurementcategory | yes | category | text | none (goods, services, works) |
| tender_mainprocurementcategorydetails | yes | category_detail | text | trim |
| tender_procurementmethoddetails | yes | procurement_method | text | trim |
| tender_numberoftenderers | yes | number_of_tenderers | integer | cast |
| tender_value_amount | yes | estimated_amount | numeric | cast |
| tender_value_currency | yes | currency | text | none (PYG or USD) |
| tender_datepublished | yes | published_at | timestamptz | cast |
| tender_status | yes | tender_status | text | none |
| all other columns (39) | no | | | constant, almost empty or not needed for analysis |

## Business rules

- Count processes with `count(ocid)`, never `count(tender_id)`.
- Estimated amount totals only include `currency = 'PYG'`.
- `number_of_tenderers` NULL means "unknown", not zero: leave NULLs out of averages.
- Estimated amount (main) is not the awarded amount (awards); never mix them.

## Known data issues / future work

- `tender_id` is not unique (10,870 distinct of 10,876 rows).
- 1,314 processes have no `number_of_tenderers`.
- A few rows have no buyer (6), category (7), currency (13) or estimated amount (32).
- Dates come with a `-04:00` offset, although Paraguay is UTC-3 since Oct 2024.

