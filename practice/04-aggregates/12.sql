-- exercise: List the total slots booked per facility per month, part 2
SELECT 
	facid, 
	EXTRACT(MONTH FROM starttime) as month, 
	sum(slots) as slots 
FROM cd.bookings WHERE starttime >= '2012-01-01' and starttime < '2013-01-01'
GROUP BY GROUPING SETS ((facid, EXTRACT(MONTH FROM starttime)), facid, ())
ORDER BY facid, month;
