--before 1nf
CREATE TABLE Student (
    student_id INT,
    student_name VARCHAR(50),
    subjects VARCHAR(100)
);

INSERT INTO Student VALUES
(101, 'Navya', 'C, C++, Python'),
(102, 'Ravi', 'Java, SQL'),
(103, 'Priya', 'C++, HTML, CSS');


--after 1NF
CREATE TABLE Student_1NF (
    student_id INT,
    student_name VARCHAR(50),
    subject VARCHAR(30)
);

INSERT INTO Student_1NF VALUES
(101, 'Navya', 'C'),
(101, 'Navya', 'C++'),
(101, 'Navya', 'Python'),
(102, 'Ravi', 'Java'),
(102, 'Ravi', 'SQL'),
(103, 'Priya', 'C++'),
(103, 'Priya', 'HTML'),
(103, 'Priya', 'CSS');
