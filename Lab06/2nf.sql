DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS enrollment;

CREATE TABLE student (
    student_id  INT PRIMARY KEY,
    name        VARCHAR(100),
    address     VARCHAR(150),
    city        VARCHAR(100),
    zipcode     VARCHAR(20)
);

CREATE TABLE enrollment (
    student_id      INT,
    course_id       VARCHAR(20),
    enrollment_date DATE,
    mark            CHAR(1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);
