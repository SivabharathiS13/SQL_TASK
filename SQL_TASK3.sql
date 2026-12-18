CREATE DATABASE Day2_Practice;
USE Day2_Practice
CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);
INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);
SELECT Name, Age, Department 
FROM Students
WHERE Age=18 AND Department='CSE';
SELECT  Name
FROM Students
WHERE Department='IT' OR 'ECE';
SELECT Name, Marks, Department
FROM Students
WHERE Marks!=92;
SELECT Name 
FROM Students
WHERE Name LIKE '%i';
SELECT Name, Marks, Department
FROM Students 
WHERE Marks BETWEEN 75 AND 90;
SELECT Name, Department
FROM Students 
WHERE Department IN ('CSE', 'ECE', 'IT' );
SELECT Name, Marks,
       CASE
           WHEN Marks >= 40 THEN 'Pass'
           ELSE 'Fail'
       END AS Result
FROM Students;







