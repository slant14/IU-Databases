DROP TABLE IF EXISTS enrollment;

CREATE TABLE enrollment (
    student_id    INTEGER,
    name          VARCHAR(100),
    address       VARCHAR(150),
    city          VARCHAR(100),
    zipcode       VARCHAR(20),
    course_id     VARCHAR(20),
    enrollment_date DATE,
    mark          CHAR(1)
);

INSERT INTO enrollment VALUES
(210, 'Alex',     '100 Mountain Rd',    'Hilltown',   'HT4 9PR', 'CSE101', '2002-11-11', 'B'),
(210, 'Alex',     '100 Mountain Rd',    'Hilltown',   'HT4 9PR', 'CSE102', '2002-12-11', 'A'),
(210, 'Alex',     '100 Mountain Rd',    'Hilltown',   'HT4 9PR', 'MTH201', '2002-01-12', 'C'),
(311, 'Bailey',   '50 River St',        'Riverton',   'RT3 8NN', 'CSE101', '2002-10-11', 'B'),
(311, 'Bailey',   '50 River St',        'Riverton',   'RT3 8NN', 'MTH201', '2002-12-15', 'B'),
(422, 'Charlie',  '200 Hilltop Ave',    'Hilltown',   'HT4 9PR', 'CSE102', '2002-12-15', 'A'),
(533, 'Danielle', '22 Greenwood Path',  'Forestville','FV6 7YT', 'CSE101', '2002-12-16', 'B'),
(650, 'Shawn',    '67 Greenwood Path',  'Forestville','FV6 7YT', 'MTH201', '2002-12-18', 'A');
