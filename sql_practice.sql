-- SQL Practice File by Bhavya
-- Demonstration of hands-on SQL skills

-- 1. Create a sample database
CREATE DATABASE IF NOT EXISTS CollegeDB;
USE CollegeDB;

-- 2. Create tables
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 3. Insert sample data
INSERT INTO Students VALUES
(1, 'Bhavya', 21, 'Computer Science'),
(2, 'Amit', 22, 'Electronics'),
(3, 'Riya', 20, 'Mechanical'),
(4, 'Neha', 21, 'Computer Science');

INSERT INTO Courses VALUES
(101, 'Database Systems', 4),
(102, 'Operating Systems', 3),
(103, 'Data Structures', 4);

INSERT INTO Enrollments (student_id, course_id, marks) VALUES
(1, 101, 88),
(1, 103, 92),
(2, 101, 75),
(3, 102, 80),
(4, 103, 95);

-- 4. Simple SELECT query
SELECT * FROM Students;

-- 5. Filtering data
SELECT name, department FROM Students WHERE department = 'Computer Science';

-- 6. JOIN example
SELECT s.name, c.course_name, e.marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 7. Aggregate query with GROUP BY
SELECT s.department, AVG(e.marks) AS avg_marks
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.department;

-- 8. ORDER BY example
SELECT name, age FROM Students ORDER BY age DESC;

-- 9. Subquery example
SELECT name FROM Students 
WHERE student_id IN (SELECT student_id FROM Enrollments WHERE marks > 90);

-- 10. Update example
UPDATE Students SET age = 22 WHERE name = 'Bhavya';

-- 11. Delete example
DELETE FROM Enrollments WHERE marks < 80;

-- End of SQL practice file
