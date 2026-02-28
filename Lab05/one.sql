SELECT COUNT(t.id) AS students_num
FROM section s
JOIN takes t
  ON  s.course_id = t.course_id
  AND s.sec_id    = t.sec_id
  AND s.semester  = t.semester
  AND s.year      = t.year
WHERE s.semester = 'Spring'
GROUP BY s.course_id, s.sec_id, s.semester, s.year
ORDER BY students_num DESC
LIMIT 1;
