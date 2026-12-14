# staging.awards

## Purpose

A clean, typed version of `raw.awards`. It only renames, casts and derives
columns; no rows are deleted.

## Grain and primary key

One row = one award within one contracting process.
Primary key: `(award_id, ocid)`. `award_id` alone is not unique.

## Columns

| source column | keep? | target name | type | transformation |
| --- | --- | --- | --- | --- |
| id | yes | award_id | text | none |
| main_ocid | yes | ocid | text | none |
| date | yes | award_date | timestamptz | cast |
| status | yes | status | text | lowercase; if NULL and statusdetails = 'Vencida Orden de Compra' → 'expired' |
| statusdetails | no | | | only used to derive status |
| value_amount | yes | amount | numeric | cast; not integer (values > 2.1 billion overflow) |
| value_currency | yes | currency | text | none (PYG or USD) |
| main_id | no | | | redundant with ocid |
| buyer_id, buyer_name | no | | | take it from main, belongs to the process |
| invitationid | no | | | almost empty |
| relatedbids | no | | | almost empty |

## Business rules

- Awarded amount = sum of `amount` where `status <> 'cancelled'` and `amount > 0`.
- Expired awards count; cancelled awards never count.
- Totals only include `currency = 'PYG'`. Never mix PYG and USD.

## Known data issues / future work

- 87 awards are labeled USD. Many have amounts that only make sense in PYG
  (e.g. tender Lp1753-23, ANDE: 504,411,573,875 "USD"; public estimate
  US$ 117–126M). They are kept in the table but excluded from totals.
- Most are from ANDE, but not all (PETROPAR too).
- Future: detect and fix the wrong currency (hypothesis: new UUID-style tender ids).
