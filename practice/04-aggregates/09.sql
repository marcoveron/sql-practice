-- exercise: Find the total revenue of each facility
-- 0 memid is a guest, not a memeber
SELECT fc.name, 
		SUM((CASE WHEN bk.memid = 0 THEN fc.guestcost ELSE fc.membercost END) * bk.slots) AS revenue 
FROM cd.bookings bk 
LEFT JOIN cd.facilities fc ON bk.facid = fc.facid 
GROUP BY fc.name 
HAVING SUM((CASE WHEN bk.memid = 0 THEN fc.guestcost ELSE fc.membercost END) * bk.slots) < 1000
ORDER BY revenue;