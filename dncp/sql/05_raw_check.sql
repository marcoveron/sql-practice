-- main table primary key is the ocid columns 
SELECT COUNT(*) FROM raw.main;
SELECT COUNT(DISTINCT ocid) FROM raw.main;

-- awards table primary key is a combination of two columns id and main_ocid
SELECT COUNT(*) FROM raw.awards;
SELECT COUNT(DISTINCT concat(id,main_ocid)) FROM raw.awards;

-- parties table primary key is a combination of two columns id and main_ocid
SELECT COUNT(*) FROM raw.parties;
SELECT COUNT(DISTINCT CONCAT(id, main_ocid)) FROM raw.parties;

-- awards_suppliers table primary key is a combination of three columns id, main_ocid and awards_id
SELECT COUNT(*) FROM raw.awards_suppliers;
SELECT COUNT(DISTINCT CONCAT(id, main_ocid, awards_id)) FROM raw.awards_suppliers;


