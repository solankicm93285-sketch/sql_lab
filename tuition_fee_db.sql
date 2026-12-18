-- Tuition Fee Database Assignment
-- Run this complete file from top to bottom.
-- Sample months used: October 2026 and November 2026.

DROP DATABASE IF EXISTS tuition_fee_db;
CREATE DATABASE tuition_fee_db;
USE tuition_fee_db;

-- Task 1: Create parent tables first.

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    class VARCHAR(20) NOT NULL,
    city VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL
);

-- Create payments after both parent tables.
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paid_on DATE NOT NULL,
    CONSTRAINT fk_payments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_payments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- Task 2: Insert students and courses before payments.

INSERT INTO students (student_id, name, class, city)
VALUES
(1, 'Aarav Patel', '10A', 'Ahmedabad'),
(2, 'Diya Shah', '10B', 'Gandhinagar'),
(3, 'Rohan Mehta', '11A', 'Ahmedabad'),
(4, 'Isha Desai', '11B', 'Vadodara'),
(5, 'Kabir Joshi', '12A', 'Surat');

INSERT INTO courses (course_id, course_name, monthly_fee)
VALUES
(1, 'Mathematics', 800.00),
(2, 'Science', 1500.00),
(3, 'Computer', 2500.00);

-- Ten assignment payments in two different months.
-- October hand addition: 800 + 1500 + 2500 + 800 + 1500 = 7100.
-- November hand addition: 2500 + 800 + 1500 + 2500 + 800 = 8100.
INSERT INTO payments (student_id, course_id, amount, paid_on)
VALUES
(1, 1, 800.00,  '2026-10-03'),
(2, 2, 1500.00, '2026-10-07'),
(3, 3, 2500.00, '2026-10-12'),
(4, 1, 800.00,  '2026-10-18'),
(5, 2, 1500.00, '2026-10-25'),
(1, 3, 2500.00, '2026-11-02'),
(2, 1, 800.00,  '2026-11-06'),
(3, 2, 1500.00, '2026-11-11'),
(4, 3, 2500.00, '2026-11-17'),
(5, 1, 800.00,  '2026-11-24');

-- Update one course fee.
UPDATE courses
SET monthly_fee = 900.00
WHERE course_id = 1;

-- Insert one temporary payment and delete it to demonstrate DELETE.
-- The ten assignment payments above remain unchanged.
INSERT INTO payments (student_id, course_id, amount, paid_on)
VALUES (1, 1, 900.00, '2026-12-01');

DELETE FROM payments
WHERE payment_id = LAST_INSERT_ID();

-- JOIN report: student, course, amount and payment date.
SELECT
    s.name AS student_name,
    c.course_name,
    p.amount,
    p.paid_on
FROM payments p
INNER JOIN students s
    ON p.student_id = s.student_id
INNER JOIN courses c
    ON p.course_id = c.course_id
ORDER BY p.paid_on;


-- Task 3: Monthly fee summary procedure.
DELIMITER $$

CREATE PROCEDURE monthly_fee_summary(
    IN p_month INT,
    IN p_year INT
)
BEGIN
    -- Course-wise payment count and collection for the selected month.
    SELECT
        c.course_name,
        COUNT(p.payment_id) AS payment_count,
        COALESCE(SUM(p.amount), 0) AS total_collected
    FROM courses c
    LEFT JOIN payments p
        ON c.course_id = p.course_id
        AND MONTH(p.paid_on) = p_month
        AND YEAR(p.paid_on) = p_year
    GROUP BY c.course_id, c.course_name
    ORDER BY c.course_name;

    -- Grand total in a separate SELECT.
    SELECT
        COALESCE(SUM(amount), 0) AS grand_total
    FROM payments
    WHERE MONTH(paid_on) = p_month
      AND YEAR(paid_on) = p_year;
END $$

DELIMITER ;


-- Task 4: Call the procedure for both months in the sample data.
CALL monthly_fee_summary(10, 2026);
CALL monthly_fee_summary(11, 2026);

-- Check the ten retained payment rows.
SELECT COUNT(*) AS remaining_assignment_payments
FROM payments;

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM payments;
