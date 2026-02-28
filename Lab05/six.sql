CREATE TABLE grade_points (
  grade  VARCHAR(2) PRIMARY KEY,
  points NUMERIC(3,2)
);

INSERT INTO grade_points (grade, points) VALUES
  ('A', 4.0), ('A+', 4.0), ('A-', 4.0),
  ('B', 3.0), ('B+', 3.0), ('B-', 3.0),
  ('C', 2.0), ('C+', 2.0), ('C-', 2.0),
  ('D', 1.0), ('D+', 1.0), ('D-', 1.0),
  ('F', 0.0);

SELECT
  s.id,
  s.name,
  CASE
    WHEN EXISTS (
      SELECT 1 FROM takes t2
      WHERE t2.id = s.id AND t2.grade IS NULL
    ) THEN NULL
    ELSE (
      SELECT ROUND(
        SUM(gp.points * c.credits)::NUMERIC / NULLIF(SUM(c.credits), 0),
        2
      )
      FROM takes t3
      JOIN grade_points gp ON t3.grade = gp.grade
      JOIN course       c  ON t3.course_id = c.course_id
      WHERE t3.id = s.id
    )
  END AS gpa
FROM student s
ORDER BY s.id;
