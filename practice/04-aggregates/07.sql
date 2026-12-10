-- exercise: Find the count of members who have made at least one booking
-- learned that DISCTINCT keyword must be inside the count function to count only the unique values
SELECT count(DISTINCT memid) FROM cd.bookings;