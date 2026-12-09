-- W1
SELECT members.membership, count(members.member_id), ROUND(SUM(trips.cost), 2) FROM members, trips GROUP BY members.membership ORDER BY count(members.member_id) DESC;
-- W2

-- W3

-- W4

-- W5