USE college;

CREATE TABLE IF NOT EXISTS students (
  student_id int PRIMARY KEY,
  name text,
  department text,
  year int,
  email text
);

-- CREATE
INSERT INTO students (student_id, name, department, year, email)
VALUES (101, 'Sandhya', 'Data Science', 1, 'sandhya@gmail.com');

INSERT INTO students (student_id, name, department, year, email)
VALUES (102, 'Anitha', 'Computer Science', 1, 'anitha@gmail.com');

INSERT INTO students (student_id, name, department, year, email)
VALUES (103, 'Rahul', 'Data Science', 1, 'rahul@gmail.com');

INSERT INTO students (student_id, name, department, year, email)
VALUES (104, 'Kaviya', 'Data Science', 2, 'kaviya@gmail.com');

INSERT INTO students (student_id, name, department, year, email)
VALUES (105, 'Arun', 'Computer Applications', 3, 'arun@gmail.com');

-- READ
SELECT * FROM students;

-- UPDATE
UPDATE students
SET email = 'sandhya.b@gmail.com',
    year = 2
WHERE student_id = 101;

SELECT * FROM students
WHERE student_id = 101;

-- DELETE
DELETE FROM students
WHERE student_id = 103;

SELECT * FROM students;
