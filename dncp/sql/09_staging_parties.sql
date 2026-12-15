DROP TABLE IF EXISTS staging.parties;

CREATE TABLE staging.parties AS 
SELECT 
    id                                   AS party_id,
    main_ocid                            AS ocid,
    trim(name)                           AS party_name,
    roles,
    coalesce('buyer' = ANY(string_to_array(roles, ',')), false) AS is_buyer,
    coalesce('tenderer' = ANY(string_to_array(roles, ',')), false) AS is_tenderer,
    coalesce('supplier' = ANY(string_to_array(roles, ',')), false) AS is_supplier,
    details_level                        AS entity_level,
    details_entitytype                   AS entity_type,
    address_region                       AS region,
    trim(address_locality)               AS locality,
    address_countryname                  AS country

FROM raw.parties;


ALTER TABLE staging.parties ADD PRIMARY KEY (party_id, ocid);

-- validations
SELECT count(*) FROM staging.parties;    -- expected 59128
SELECT count(*) FILTER (WHERE is_tenderer) AS tenderers,
       count(*) FILTER (WHERE is_supplier) AS suppliers,
       count(*) FILTER (WHERE is_buyer)    AS buyers
FROM staging.parties;   -- expected 26968 / 14627 / 11091 (5 rows repeat 'tenderer' in roles)
