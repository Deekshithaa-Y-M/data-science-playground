CREATE KEYSPACE IF NOT EXISTS college
WITH replication = {
  'class': 'SimpleStrategy',
  'replication_factor': 1
};

USE college;

CREATE TABLE IF NOT EXISTS student (
  student_id int PRIMARY KEY,
  name text,
  department text,
  year int,
  email text
);

INSERT INTO student (student_id, name, department, year, email)
VALUES (101, 'Anu', 'Data Science', 1, 'anu@gmail.com');

INSERT INTO student (student_id, name, department, year, email)
VALUES (102, 'Priya', 'Computer Science', 2, 'priya@gmail.com');

INSERT INTO student (student_id, name, department, year, email)
VALUES (103, 'Rahul', 'Information Technology', 3, 'rahul@gmail.com');

INSERT INTO student (student_id, name, department, year, email)
VALUES (104, 'Kaviya', 'Data Science', 2, 'kaviya@gmail.com');

INSERT INTO student (student_id, name, department, year, email)
VALUES (105, 'Arun', 'Computer Applications', 3, 'arun@gmail.com');

DESCRIBE TABLE student;
SELECT * FROM student;
