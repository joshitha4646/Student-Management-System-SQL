-- Create Database
CREATE DATABASE StudentDB;

USE StudentDB;

-- Create Student Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(30),
    Year INT,
    CGPA DECIMAL(3,2)
);

-- Insert Records
INSERT INTO Students VALUES
(101, 'Rahul', 'CSE', 2, 8.5),
(102, 'Priya', 'ECE', 3, 9.1),
(103, 'Arjun', 'CSE', 1, 8.0),
(104, 'Sneha', 'IT', 4, 9.3),
(105, 'Kiran', 'EEE', 2, 7.8);

-- Display all students
SELECT * FROM Students;

-- Students with CGPA above 8.5
SELECT * FROM Students
WHERE CGPA > 8.5;

-- Students from CSE Department
SELECT * FROM Students
WHERE Department='CSE';

-- Update Student CGPA
UPDATE Students
SET CGPA=8.8
WHERE StudentID=103;

-- Delete a Student
DELETE FROM Students
WHERE StudentID=105;

-- Count Students
SELECT COUNT(*) AS TotalStudents
FROM Students;

-- Average CGPA
SELECT AVG(CGPA) AS AverageCGPA
FROM Students;

-- Sort by CGPA
SELECT * FROM Students
ORDER BY CGPA DESC;