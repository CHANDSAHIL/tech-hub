CREATE TABLE students (
  id INT PRIMARY KEY,
  first_name VARCHAR(8) NOT NULL,
  last_name VARCHAR(8),
);

CREATE TABLE subjects (
  id INT PRIMARY KEY,
  subject_name VARCHAR(10) NOT NULL
);

CREATE TABLE stu_sub_map (
  std_id INT,
  sub_id INT,

  INDEX std_index (std_id),
  Index sub_index (sub_id)
);

-- CREATE INDEX std_index ON stu_sub_map (std_id)

INSERT INTO students
VALUES 
(1, 'Sahil', 'Chand'),
(2, 'Vishal', 'Kumar'),
(3, 'Sandy', 'Digh'),
(4, 'Ankit', 'Dhand'),
(5, 'Sonu', NULL);

INSERT INTO subjects 
VALUES 
(1, 'Maths'),
(2, 'Science'),
(3, 'Physics'),
(4, 'Chemistry'),
(5, 'Social');

INSERT INTO stu_sub_map
VALUES
(1, 1),
(1, 2),
(2, 2),
(2, 3),
(3, 4);

SELECT * FROM students;

SELECT * FROM students
WHERE id = 1;

SELECT * FROM students
WHERE last_name IS NOT NULL;

SELECT COUNT(id) FROM students
WHERE last_name IS NULL;

-- To fetch using pattern search %(any number of any chars), _(single any character)
SELECT COUNT(*) FROM students
WHERE first_name NOT LIKE '%Sahi%';

-- Order
SELECT first_name from students 
ORDER BY id, first_name DESC;

-- Logical operations using AND OR
SELECT * FROM students
WHERE id = 1 AND first_name LIKE '%Sah%';

UPDATE stu_sub_map
SET sub_id = 3
WHERE std_id = 3;

/*
DELETE FROM tableName
WHERE condition;

deltes the complete table even the schema.
DROP tablename;

deletes all the rows but keeps the schema.
TRUNCATE tablename;
*/

/*
SELECT * FROM tablename
WHERE condition
LIMIT limit OFFSET offset;
*/
-- To fetch count of subjects each student has.
SELECT std_id, COUNT(DISTINCT(sub_id)) FROM stu_sub_map
GROUP BY std_id;

SELECT * FROM students
WHERE id IN (1, 2);

SELECT A.std_id, A.sub_id, subjects.subject_name FROM stu_sub_map AS A
INNER JOIN subjects
ON A.sub_id = subjects.id;

-- To fetch the students-subjects relation.
SELECT students.id, subjects.subject_name FROM stu_sub_map
INNER JOIN students
ON stu_sub_map.std_id = students.id
INNER JOIN subjects 
ON stu_sub_map.sub_id = subjects.id;

SELECT A.first_name, subjects.subject_name FROM subjects
INNER JOIN (
  SELECT students.first_name, stu_sub_map.sub_id FROM students
  INNER JOIN stu_sub_map
  ON students.id = stu_sub_map.std_id
) AS A
ON subjects.id = A.sub_id
ORDER BY A.first_name, subjects.subject_name;

/*
ALTER TABLE tablename
ADD/RENAME/DROP column_name data_type
*/

/*
CREATE PROCEDURE procedure_name
  @param1 datatype,
  @param2 datatype
AS
BEGIN
  -- SQL_statements to be executed
  SELECT column1, column2
  FROM table_name
  WHERE columnN = @paramN;
END;

EXEC procedure_name @param1 = value1, @param2 = value2;
