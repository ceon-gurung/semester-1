-- W1
SELECT members.membership, count(members.member_id), ROUND(SUM(trips.cost), 2) FROM members JOIN trips ON members.member_id = trips.member_id GROUP BY members.membership ORDER BY count(members.member_id) DESC;
-- W2
SELECT members.first_name, members.last_name, count(trips.member_id) FROM members JOIN trips ON members.member_id = trips.member_id GROUP BY members.first_name HAVING (count(trips.member_id) > 10) ORDER BY count(trips.member_id) DESC, members.last_name;
-- W3
SELECT trips.trip_id, members.last_name, stations.name, trips.duration_mins FROM trips, members, stations WHERE trips.member_id = members.member_id AND trips.start_station = stations.station_id GROUP BY trips.trip_id HAVING (trips.duration_mins > 60) ORDER BY trips.duration_mins desc;
-- W4
SELECT stations.name, count(trips.trip_id) FROM stations JOIN trips ON stations.station_id = trips.start_station WHERE trips.start_time LIKE '2026-11%' GROUP BY stations.name HAVING(count(trips.trip_id) > 5) ORDER BY count(trips.trip_id) DESC, stations.name;
-- W5
SELECT members.last_name, ROUND(SUM(trips.cost), 2) FROM members JOIN trips ON members.member_id = trips.member_id WHERE trips.trip_id != '1' AND trips.trip_id != '3' AND trips.trip_id != '58' AND trips.trip_id != '90' AND trips.trip_id != '109' AND trips.trip_id != '115' AND trips.trip_id != '99' AND trips.trip_id != '102' AND trips.trip_id != '46' AND trips.trip_id != '68' AND trips.trip_id != '22' GROUP BY members.last_name HAVING (SUM(trips.cost) > 70) ORDER BY members.member_id desc;