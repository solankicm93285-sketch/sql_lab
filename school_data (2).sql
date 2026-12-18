-- Run school_setup.sql first (it creates school_db and the empty tables).
USE school_db;

-- Task 1: 8 students in one multi-row INSERT
INSERT INTO students (roll_no, name, class, city, email) VALUES
(1, 'Aarav Patel',   '9A', 'Ahmedabad', 'aarav.patel@example.com'),
(2, 'Diya Sharma',   '9A', 'Jaipur',    'diya.sharma@example.com'),
(3, 'Rohan Mehta',   '9B', 'Surat',     'rohan.mehta@example.com'),
(4, 'Ananya Iyer',   '9A', 'Chennai',   'ananya.iyer@example.com'),
(5, 'Kabir Singh',   '9B', 'Delhi',     'kabir.singh@example.com'),
(6, 'Meera Nair',    '9A', 'Kochi',     'meera.nair@example.com'),
(7, 'Vihaan Gupta',  '9B', 'Lucknow',   'vihaan.gupta@example.com'),
(8, 'Isha Reddy',    '9B', 'Hyderabad', 'isha.reddy@example.com');

-- 5 subjects in one multi-row INSERT
INSERT INTO subjects (subject_id, subject_name, max_marks) VALUES
(1, 'Maths',          100),
(2, 'Science',        100),
(3, 'English',        100),
(4, 'Hindi',          100),
(5, 'Social Science', 100);

SELECT * FROM students;
SELECT * FROM subjects;

-- Task 2: 20 marks rows (students 1-5 x subjects 1-4; subject 5 gets none)
INSERT INTO marks (roll_no, subject_id, marks_obtained) VALUES
(1, 1, 78), (1, 2, 85), (1, 3, 67), (1, 4, 92),
(2, 1, 56), (2, 2, 72), (2, 3, 88), (2, 4, 41),
(3, 1, 90), (3, 2, 64), (3, 3, 73), (3, 4, 58),
(4, 1, 35), (4, 2, 49), (4, 3, 61), (4, 4, 70),
(5, 1, 82), (5, 2, 95), (5, 3, 77), (5, 4, 98);

SELECT * FROM marks;

-- Task 3: UPDATEs (Safe Updates off for this session because class is not a key column)
SET SQL_SAFE_UPDATES = 0;

UPDATE students SET class = '10A' WHERE class = '9A';
SELECT * FROM students;

UPDATE students SET city = 'Vadodara' WHERE roll_no = 3;
SELECT * FROM students WHERE roll_no = 3;

UPDATE marks SET marks_obtained = marks_obtained + 5 WHERE marks_id = 3;
SELECT * FROM marks WHERE marks_id = 3;

-- Task 4: duplicate row on purpose, then remove just one copy
SELECT * FROM marks LIMIT 5;

INSERT INTO marks (roll_no, subject_id, marks_obtained) VALUES (5, 1, 82);
SELECT * FROM marks WHERE roll_no = 5 AND subject_id = 1;

DELETE FROM marks
WHERE roll_no = 5 AND subject_id = 1 AND marks_obtained = 82
ORDER BY marks_id DESC
LIMIT 1;
SELECT * FROM marks WHERE roll_no = 5 AND subject_id = 1;

-- Delete a student's marks first, then the student
SELECT * FROM marks LIMIT 5;          -- before

DELETE FROM marks WHERE roll_no = 2;
DELETE FROM students WHERE roll_no = 2;

SELECT * FROM marks LIMIT 5;          -- after
SELECT * FROM students;

SET SQL_SAFE_UPDATES = 1;
