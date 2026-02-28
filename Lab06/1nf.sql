DROP TABLE IF EXISTS enrollment;

CREATE TABLE enrollment (
    student_id      INT,
    name            VARCHAR(100),
    address         VARCHAR(150),
    city            VARCHAR(100),
    zipcode         VARCHAR(20),
    course_id       VARCHAR(20),
    enrollment_date DATE,
    mark            CHAR(1),
    PRIMARY KEY (student_id, course_id)
);
