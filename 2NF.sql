CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(50)
);

CREATE TABLE Marks (
    student_id INT,
    course_id VARCHAR(10),
    marks INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(101, 'Navya'),
(102, 'Ravi');

INSERT INTO Course VALUES
('C1', 'C'),
('C2', 'Python'),
('C3', 'DBMS');

INSERT INTO Marks VALUES
(101, 'C1', 85),
(101, 'C2', 90),
(102, 'C1', 80),
(102, 'C3', 88);

--Verification Query (JOIN)
SELECT S.student_name, C.course_name, M.marks
FROM Marks M
JOIN Student S ON M.student_id = S.student_id
JOIN Course C ON M.course_id = C.course_id;
