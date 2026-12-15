CREATE SCHEMA IF NOT EXISTS marts;

DROP TABLE IF EXISTS marts.top_suppliers;

CREATE TABLE marts.top_suppliers AS 
SELECT 
    aws.supplier_id, 
    max(aws.supplier_name) AS supplier_name, 
    sum(aw.amount) AS total_awarded,
    count(DISTINCT aw.ocid) AS processes_won
FROM 
    staging.awards as aw    
    INNER JOIN staging.awards_suppliers as aws 
        ON 
            aw.award_id = aws.award_id 
            AND aw.ocid = aws.ocid 
WHERE 
    status != 'cancelled' 
    AND amount > 0 
    AND currency = 'PYG' 
GROUP BY 
    aws.supplier_id;

-- validation 

SELECT * FROM marts.top_suppliers ORDER BY total_awarded DESC LIMIT 10; -- expected: the top 10 suppliers 
