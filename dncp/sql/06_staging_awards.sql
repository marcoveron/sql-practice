CREATE SCHEMA IF NOT EXISTS staging;

DROP TABLE IF EXISTS staging.awards;

CREATE TABLE staging.awards AS
SELECT 
	id	AS award_id,
	main_ocid	AS ocid,
	date::timestamptz	AS award_date,
	CASE 
		WHEN status IS NULL AND statusdetails = 'Vencida Orden de Compra' THEN 'expired'
	     	ELSE lower(status)
	END AS status,
	value_amount::numeric	AS amount,
	value_currency	AS currency
FROM raw.awards;

ALTER TABLE staging.awards ADD PRIMARY KEY (award_id, ocid);

-- expected: 16.545, same as raw
SELECT COUNT(*) FROM staging.awards;

-- expected: 38 with status = 'expired' 
SELECT status, COUNT(*) FROM staging.awards GROUP BY status;
