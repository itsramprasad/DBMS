-- Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    marks INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Insert data
INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');

INSERT INTO Student VALUES
(101, 'Navya', 1, 85),
(102, 'Ravi', 2, 78),
(103, 'Priya', 1, 92),
(104, 'Kiran', 3, 67),
(105, 'Meena', NULL, 80);



--sub queries
--Find all students who scored more than the average marks of all students

SELECT name, marks
FROM Student
WHERE marks > (SELECT AVG(marks) FROM Student);

--Find departments having at least one student with marks > 80

SELECT dept_name
FROM Department
WHERE dept_id IN (
    SELECT dept_id
    FROM Student
    WHERE marks > 80
);

--Subquery with IN

SELECT name
FROM Student
WHERE dept_id IN (SELECT dept_id FROM Department WHERE dept_name = 'CSE');


--subquery with any/all
-- Students whose marks are greater than ANY ECE student’s marks
SELECT name, marks
FROM Student
WHERE marks > ANY (
    SELECT marks FROM Student WHERE dept_id = 2
);

-- Students whose marks are greater than ALL ECE student’s marks
SELECT name, marks
FROM Student
WHERE marks > ALL (
    SELECT marks FROM Student WHERE dept_id = 2
);
--Correlated Subquery

SELECT name, dept_id, marks
FROM Student S
WHERE marks > (
    SELECT AVG(marks)
    FROM Student
    WHERE dept_id = S.dept_id
);


--Subquery in FROM Clause
SELECT dept_id, AVG(marks) AS avg_marks
FROM Student
GROUP BY dept_id
HAVING AVG(marks) > (
    SELECT AVG(marks) FROM Student
);
