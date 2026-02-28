SELECT t.id, SUM(c.credits) AS total_credits
FROM takes t
JOIN course c ON t.course_id = c.course_id
WHERE t.grade IS NOT NULL
  AND t.grade <> 'F'
GROUP BY t.id;
