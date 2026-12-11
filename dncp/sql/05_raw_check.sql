-- primary key control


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

--------------------

-- orphans control 
-- expected results: 0

-- awards -> main (ocid)
SELECT count(*) AS awards_huerfanos
FROM raw.awards a
LEFT JOIN raw.main m ON a.main_ocid = m.ocid
WHERE m.ocid IS NULL;

-- parties -> main (ocid)
SELECT count(*) AS parties_huerfanos
FROM raw.parties p
LEFT JOIN raw.main m ON p.main_ocid = m.ocid
WHERE m.ocid IS NULL;

-- awards_suppliers -> awards
-- awards key is (id, main_ocid)
-- awards_suppliers key is (id, main_ocid, awards_id) 
SELECT count(*) AS suppliers_huerfanos
FROM raw.awards_suppliers s
LEFT JOIN raw.awards a
  ON s.awards_id = a.id
 AND s.main_ocid = a.main_ocid
WHERE a.id IS NULL;

-----------------------

--awards amount control

-- findings:
-- there are 66 cancelled awards with amounts
-- there are 38 active awards with 0 amount_value and 1 active with NULL amount_value. 39 in total
-- there are 38 awards with no status

SELECT status, COUNT(*) FILTER (WHERE value_amount is NULL) as no_amount, COUNT(*) FILTER (WHERE value_amount = '0') as Zero, COUNT(*) FILTER(WHERE value_amount != '0') as Non_Zero FROM raw.awards GROUP BY status;

-- rule: "monto adjudicado" = status is != 'cancelled' where value_amount > '0';

-- notes: 
-- careful with this (status is != 'cancelled') because no status means it's a NULL value (to keep in mind for later)
