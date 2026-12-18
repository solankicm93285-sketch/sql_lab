USE school_db;

-- Task 1: Add Foreign Keys

ALTER TABLE marks
ADD CONSTRAINT fk_marks_student
FOREIGN KEY (roll_no)
REFERENCES students(roll_no);

ALTER TABLE marks
ADD CONSTRAINT fk_marks_subject
FOREIGN KEY (subject_id)
REFERENCES subjects(subject_id);

-- Try inserting invalid roll number 99
-- Expected error: Cannot add or update a child row:
-- a foreign key constraint fails.

INSERT INTO marks (roll_no, subject_id, marks_obtained)
VALUES (99, 1, 85);


-- Task 2: INNER JOIN Report Card

SELECT
    s.name,
    sub.subject_name,
    m.marks_obtained,
    sub.max_marks
FROM students s
INNER JOIN marks m
    ON s.roll_no = m.roll_no
INNER JOIN subjects sub
    ON m.subject_id = sub.subject_id
WHERE s.roll_no = 1
ORDER BY sub.subject_name;


-- Task 3: LEFT JOIN Students Without Marks

INSERT INTO students (roll_no, name, class, city)
VALUES (99, 'Rahul', '10A', 'Ahmedabad');

SELECT
    s.roll_no,
    s.name
FROM students s
LEFT JOIN marks m
    ON s.roll_no = m.roll_no
WHERE m.roll_no IS NULL;


-- Task 4: RIGHT JOIN Subject-wise Marks Count

SELECT
    sub.subject_id,
    sub.subject_name,
    COUNT(m.marks_id) AS marks_count
FROM marks m
RIGHT JOIN subjects sub
    ON m.subject_id = sub.subject_id
GROUP BY sub.subject_id, sub.subject_name
ORDER BY sub.subject_id;
