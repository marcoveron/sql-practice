TRUNCATE raw.awards;

\copy raw.awards FROM '/data/2025/awards.csv' WITH (FORMAT csv, HEADER true);

SELECT COUNT(*) FROM raw.awards; 
