-- exercise: Find facilities with a total revenue less than 1000
-- 0 memid is a guest, not a memeber
-- learned that aliases don't work with having, so using a subquery is more comfortable 

SELECT name, revenue FROM (SELECT fc.name, SUM((CASE WHEN bk.memid = 0 THEN fc.guestcost ELSE fc.membercost END) * bk.slots) AS revenue
FROM cd.bookings bk 
LEFT JOIN cd.facilities fc ON bk.facid = fc.facid 
GROUP BY fc.name) as agg
WHERE revenue < 1000
ORDER BY revenue;