-- exercise: Output the facility id that has the highest number of slots booked
SELECT facid, SUM(slots) FROM cd.bookings GROUP BY facid ORDER BY SUM(slots) desc LIMIT 1;
