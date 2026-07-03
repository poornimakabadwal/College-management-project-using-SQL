create database college_management;
use college_management;
create table students(
student_id int primary key,
student_name varchar(50),
department varchar(50),
year int);

create table attendance(
attendance_id	INT	Primary Key,
student_id	INT,
attendance_percent	DECIMAL(5,2)
);


CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT
);

INSERT INTO Students VALUES
(1,'Arif','Computer Science',2),
(2,'Rahul','Commerce',1),
(3,'Aman','Computer Science',3),
(4,'Sara','Management',2),
(5,'Zoya','Commerce',1);

INSERT INTO Attendance VALUES
(101,1,92),
(102,2,68),
(103,3,88),
(104,4,79),
(105,5,60);

INSERT INTO Marks VALUES
(201,1,'SQL',89),
(202,2,'SQL',45),
(203,3,'SQL',95),
(204,4,'SQL',72),
(205,5,'SQL',38);

--  1.Total Students
SELECT COUNT(*) AS total_students FROM Students;

--  2.Average Attendance
SELECT AVG(attendance_percent) AS avg_attendance FROM Attendance;

--  3.Highest Attendance Student
SELECT s.student_name, a.attendance_percent 
FROM Students s 
JOIN Attendance a 
ON s.student_id = a.student_id 
ORDER BY attendance_percent DESC LIMIT 1;

--  4.Lowest Attendance Student
SELECT s.student_name, a.attendance_percent 
FROM Students s 
JOIN Attendance a 
ON s.student_id = a.student_id 
ORDER BY attendance_percent ASC LIMIT 1;

--  5.Students Below 75% Attendance
SELECT s.student_name, a.attendance_percent 
FROM Students s 
JOIN Attendance a 
ON s.student_id = a.student_id 
WHERE attendance_percent < 75;

 -- 6.Average Marks
SELECT AVG(marks) AS avg_marks FROM Marks;

-- 7.Highest Marks
SELECT MAX(marks) AS highest_marks FROM Marks;

--  8.Lowest Marks
SELECT MIN(marks) AS lowest_marks FROM Marks;

-- 9.Subject Wise Average Marks
SELECT subject, AVG(marks) FROM Marks GROUP BY subject;

--  10.Top 3 Students
SELECT s.student_name, m.marks 
FROM Students s 
JOIN Marks m 
ON s.student_id = m.student_id 
ORDER BY marks DESC LIMIT 3;

-- 11. Department Wise Student Count
SELECT department, COUNT(*) FROM Students GROUP BY department;

-- 12. Department with Highest Average Marks
SELECT s.department, AVG(m.marks) AS avg_marks
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
GROUP BY s.department
ORDER BY avg_marks DESC LIMIT 1;

--  13.Students Scoring Below 40
SELECT s.student_name, m.marks
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.marks < 40;

-- 14. Eligible Students for Exams
SELECT s.student_name
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id
WHERE a.attendance_percent >= 75;

-- 15. Attendance vs Marks
SELECT s.student_name, a.attendance_percent, m.marks
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id
JOIN Marks m
ON s.student_id = m.student_id;

--  16.Year Wise Average Marks
SELECT s.year, AVG(m.marks)
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
GROUP BY s.year;

--  17.Students Above Average Marks
SELECT s.student_name, m.marks
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.marks > (SELECT AVG(marks) FROM Marks);

-- 18. Most Difficult Subject
SELECT subject, AVG(marks) AS avg_marks
FROM Marks
GROUP BY subject
ORDER BY avg_marks ASC LIMIT 1;

-- 19.Pass Percentage
SELECT 
(COUNT(CASE WHEN marks >= 40 THEN 1 END) * 100.0 / COUNT(*)) 
AS pass_percentage
FROM Marks;

--  20.Student Rank List
SELECT s.student_name, m.marks,
RANK() OVER(ORDER BY m.marks DESC) AS student_rank
FROM Students s
JOIN Marks m
ON s.student_id = m.student_id;





