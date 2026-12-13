-- exercise: Find facilities with a total revenue less than 1000


SELECT name, revenue FROM (SELECT fc.name, SUM((CASE WHEN bk.memid = 0 THEN fc.guestcost ELSE fc.membercost END) * bk.slots) AS revenue
FROM cd.bookings bk 
LEFT JOIN cd.facilities fc ON bk.facid = fc.facid 
GROUP BY fc.name)
WHERE revenue < 1000
ORDER BY revenue;