DROP TABLE IF EXISTS marts.competition_by_method;
CREATE TABLE marts.competition_by_method AS

SELECT 
    initcap(procurement_method) as method, 
    count(*) as total_procurements, 
    round(avg(number_of_tenderers),2) as avg_nr_of_tenderers, 
    round(100.0 * count(*) FILTER (WHERE number_of_tenderers=1) / NULLIF(count(number_of_tenderers), 0), 2) as single_bidder_pct 
FROM staging.main as main 
GROUP BY initcap(procurement_method);

SELECT count(*) FROM marts.competition_by_method;
