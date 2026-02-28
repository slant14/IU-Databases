SELECT DISTINCT building, room_number
FROM section
GROUP BY building, room_number, time_slot_id
HAVING COUNT(*) > 1;
