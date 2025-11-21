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


--full outer join

SELECT Student.name, Department.dept_name
FROM Student
FULL JOIN Department
ON Student.dept_id = Department.dept_id;


--or in MySQL:
SELECT Student.name, Department.dept_name
FROM Student
LEFT JOIN Department ON Student.dept_id = Department.dept_id
UNION
SELECT Student.name, Department.dept_name
FROM Student
RIGHT JOIN Department ON Student.dept_id = Department.dept_id;
