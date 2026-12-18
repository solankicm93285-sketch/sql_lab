-- Make sure school_setup.sql and school_data.sql have been run first.
USE school_db;

-- Task 1: basic SELECT queries
-- 10A students sorted by name
SELECT roll_no, name AS student_name, class, city
FROM students
WHERE class = '10A'
ORDER BY name;

-- Marks of 80 or more, highest first
SELECT roll_no, subject_id, marks_obtained AS high_marks
FROM marks
WHERE marks_obtained >= 80
ORDER BY marks_obtained DESC;

-- Three highest marks
SELECT roll_no, subject_id, marks_obtained AS top_marks
FROM marks
ORDER BY marks_obtained DESC
LIMIT 3;

-- All student names with alias
SELECT name AS student_name
FROM students;

-- Task 2: aggregates
SELECT SUM(marks_obtained) AS total_marks_roll_1
FROM marks
WHERE roll_no = 1;

SELECT ROUND(AVG(marks_obtained), 2) AS avg_marks_subject_1
FROM marks
WHERE subject_id = 1;

SELECT COUNT(*) AS students_in_10A
FROM students
WHERE class = '10A';

-- Task 3: grouped queries
SELECT subject_id, ROUND(AVG(marks_obtained), 2) AS avg_marks
FROM marks
GROUP BY subject_id;

SELECT roll_no, SUM(marks_obtained) AS total_marks
FROM marks
GROUP BY roll_no
ORDER BY total_marks DESC;

SELECT subject_id, COUNT(*) AS marks_rows
FROM marks
GROUP BY subject_id;

-- Task 4: topper
SELECT roll_no, SUM(marks_obtained) AS total
FROM marks
GROUP BY roll_no
ORDER BY total DESC
LIMIT 1;
