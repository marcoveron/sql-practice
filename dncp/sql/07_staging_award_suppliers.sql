DROP TABLE IF EXISTS staging.awards_suppliers;

CREATE TABLE staging.awards_suppliers AS
SELECT 
	id	AS supplier_id,
	trim(name)	AS supplier_name,
	awards_id	AS award_id,
	main_ocid	AS ocid
FROM raw.awards_suppliers;

ALTER TABLE staging.awards_suppliers ADD PRIMARY KEY (supplier_id, award_id, ocid);

-- expected: 16549
SELECT COUNT(*) FROM staging.awards_suppliers;

