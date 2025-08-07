-- select specific columns
SELECT Name, Email FROM students;

-- Find students who enrolled after '2025-08-01'
SELECT * FROM enrollments
WHERE EnrollmentDate > '2025-08-01';

-- find course taught by mr.rajini:
SELECT * FROM courses
WHERE Instructor = 'Mr.Rajini';

-- get all students whos name contains 'a'
SELECT * FROM students
WHERE Name LIKE '%a%';

-- find courses with courseid between 1 ana 3
SELECT * FROM courses
WHERE CourseID BETWEEN 1 AND 3;

-- limit the output to 2rows from students
SELECT * FROM students
LIMIT 2;

-- get students who enrolled in courses id 1 0r 2 using in
SELECT * FROM enrollments
WHERE CourseID IN (1, 2);

-- list students in desc order of studentid
SELECT * FROM students
ORDER BY StudentID DESC;

-- use alias to rename columns
SELECT Name AS StudentName, Email AS StudentEmail FROM students;

-- list all unique instructor names
SELECT DISTINCT Instructor FROM courses;

-- join all tables and show studentname,coursename,and enrollments
SELECT s.Name AS StudentName, 
       c.CourseName, 
       e.EnrollmentDate
FROM enrollments e
JOIN students s ON e.StudentID = s.StudentID
JOIN courses c ON e.CourseID = c.CourseID;



























