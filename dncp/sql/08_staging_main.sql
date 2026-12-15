CREATE SCHEMA IF NOT EXISTS staging;

DROP TABLE IF EXISTS staging.main;

CREATE TABLE staging.main AS
SELECT
    ocid,
    tender_id,
    trim(tender_title)                           AS title,
    buyer_id,
    trim(buyer_name)                             AS buyer_name,
    tender_mainprocurementcategory               AS category,
    trim(tender_mainprocurementcategorydetails)  AS category_detail,
    trim(tender_procurementmethoddetails)        AS procurement_method,
    tender_numberoftenderers::integer            AS number_of_tenderers,
    tender_value_amount::numeric                 AS estimated_amount,
    tender_value_currency                        AS currency,
    tender_datepublished::timestamptz            AS published_at,
    tender_status
FROM raw.main;

ALTER TABLE staging.main ADD PRIMARY KEY (ocid);

-- validations
SELECT count(*) FROM staging.main;                       -- expected 10876
SELECT category, count(*) FROM staging.main GROUP BY category;
