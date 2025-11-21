-- 1️⃣ CREATE TABLE (for demonstration)
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(30)
);

-- 2️⃣ INSERT – Add data into the table
INSERT INTO Student (student_id, name, age, department)
VALUES (1, 'Navya', 20, 'CSE');

INSERT INTO Student VALUES
(2, 'Ravi', 21, 'ECE'),
(3, 'Priya', 22, 'IT'),
(4, 'Kiran', 23, 'CSE');

-- 3️⃣ SELECT – Display all records
SELECT * FROM Student;

-- 4️⃣ UPDATE – Modify data in the table
UPDATE Student
SET age = 24
WHERE student_id = 3;

-- 5️⃣ DELETE – Remove specific record
DELETE FROM Student
WHERE student_id = 2;

-- 6️⃣ SELECT – Display final data after update and delete
SELECT * FROM Student;
