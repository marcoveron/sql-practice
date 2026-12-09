\copy raw.main             FROM '/data/2025/main.csv'             WITH (FORMAT csv, HEADER true)
\copy raw.awards           FROM '/data/2025/awards.csv'           WITH (FORMAT csv, HEADER true)
\copy raw.awards_suppliers FROM '/data/2025/awards_suppliers.csv' WITH (FORMAT csv, HEADER true)
\copy raw.parties          FROM '/data/2025/parties.csv'          WITH (FORMAT csv, HEADER true)

SELECT 'main' AS tabla, count(*) FROM raw.main
UNION ALL SELECT 'awards', count(*) FROM raw.awards
UNION ALL SELECT 'awards_suppliers', count(*) FROM raw.awards_suppliers
UNION ALL SELECT 'parties', count(*) FROM raw.parties;
