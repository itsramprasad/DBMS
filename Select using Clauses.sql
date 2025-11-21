-- Create and insert data
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    marks INT
);

INSERT INTO Student VALUES
(1, 'Navya', 'CSE', 85),
(2, 'Ravi', 'ECE', 78),
(3, 'Priya', 'CSE', 92),
(4, 'Kiran', 'IT', 67),
(5, 'Divya', 'ECE', 88),
(6, 'Rahul', 'CSE', 70),
(7, 'Meena', 'IT', 80);


--using where
SELECT * 
FROM Student
WHERE marks > 80;

--using group by
SELECT department, AVG(marks) AS avg_marks
FROM Student
GROUP BY department;


--using having

SELECT department, AVG(marks) AS avg_marks
FROM Student
GROUP BY department
HAVING AVG(marks) > 80;


--using order by
SELECT name, department, marks
FROM Student
ORDER BY marks DESC;

--combining all together

SELECT department, COUNT(*) AS total_students, AVG(marks) AS avg_marks
FROM Student
WHERE marks > 70
GROUP BY department
HAVING AVG(marks) > 75
ORDER BY avg_marks DESC;
