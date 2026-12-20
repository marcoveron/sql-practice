DROP TABLE IF EXISTS marts.top_buyers;

CREATE TABLE marts.top_buyers AS
SELECT 
    buyer_id, 
    MAX(buyer_name) as buyer_name, 
    SUM(amount) as total_spent, 
    count(DISTINCT awards.ocid) AS processes 
FROM staging.main as main INNER JOIN staging.awards as awards ON main.ocid = awards.ocid 
    WHERE amount > 0 AND status != 'cancelled' AND awards.currency = 'PYG' GROUP BY buyer_id
;

SELECT COUNT(*) FROM marts.top_buyers;

