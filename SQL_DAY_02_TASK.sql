CREATE DATABASE Day2_Practice;
USE Day2_Practice;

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

SELECT * FROM Students; 
SELECT DISTINCT Department FROM Students;
SELECT * FROM Students
ORDER BY Age ASC;
SELECT Name, Marks FROM Students
ORDER BY Marks DESC;
SELECT * FROM Students
LIMIT 3;
SELECT Name FROM Students
WHERE Age > 18;
SELECT Department, COUNT(*)
FROM Students
GROUP BY Department;
SELECT Department, COUNT(*)
FROM Students
GROUP BY Department
HAVING COUNT(*) > 1;
SELECT COUNT(*) FROM Students;
SELECT SUM(Marks) FROM Students;
SELECT AVG(Marks) FROM Students;
SELECT MAX(Marks) FROM Students;
SELECT MIN(Marks) FROM Students;
SELECT MAX(Marks), MIN(Marks)
FROM Students;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');
INSERT INTO StudentDetails VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Kavin', 3);
INSERT INTO StudentDetails VALUES
(101, 'Divya', 1);
INSERT INTO StudentDetails VALUES
(104, 'Ravi', 5);
SELECT Department, AVG(Marks)
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 80;
SELECT COUNT(DISTINCT Age)
FROM Students;
SELECT Name, Department, Marks
FROM Students
ORDER BY Marks DESC
LIMIT 2;
SELECT Department, Age, COUNT(*)
FROM Students
GROUP BY Department, Age;
SELECT Department, COUNT(*), SUM(Marks)
FROM Students
GROUP BY Department
HAVING COUNT(*) >= 2 AND SUM(Marks) > 170;
SELECT AVG(Marks)
FROM Students
WHERE Department IN ('CSE', 'ECE');
SELECT Department, SUM(Marks)
FROM Students
WHERE Marks >= 85
GROUP BY Department;
SELECT Department, AVG(Marks)
FROM Students
GROUP BY Department
ORDER BY AVG(Marks) DESC
LIMIT 1;











