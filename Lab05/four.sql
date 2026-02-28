SELECT SUM(c.credits) AS total_credits
FROM takes t
JOIN course c ON t.course_id = c.course_id
WHERE t.id = '12345'
  AND t.grade = 'A';
