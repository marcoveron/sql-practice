# SQL Practice

My solutions to the [PostgreSQL Exercises](https://pgexercises.com/) (pgexercises.com),
written while learning SQL for data engineering.

## Progress
- [x] Simple SQL Queries
- [x] Joins and Subqueries
- [x] Modifying Data
- [ ] Aggregation (in progress)
- [ ] Working with Timestamps
- [ ] String Operations
- [ ] Recursive Queries

## How to run
1. Download `clubdata.sql` from pgexercises.com (not included in this repo).
2. `psql -U postgres -f clubdata.sql -d postgres -x -q`
3. Run any exercise file against the `exercises` database.

See also: [paraguay-procurement-pipeline](https://github.com/marcoveron/paraguay-procurement-pipeline),
an end-to-end project applying these skills to real public procurement data.
