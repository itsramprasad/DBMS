-- 1️⃣ CREATE TABLE
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(30)
);

-- 2️⃣ ALTER TABLE – Add a new column
ALTER TABLE Student ADD address VARCHAR(100);

-- 3️⃣ ALTER TABLE – Modify column datatype
ALTER TABLE Student MODIFY age DECIMAL(3,0);

-- 4️⃣ ALTER TABLE – Rename column
ALTER TABLE Student RENAME COLUMN name TO student_name;

-- 5️⃣ ALTER TABLE – Drop a column
ALTER TABLE Student DROP COLUMN address;

-- 6️⃣ TRUNCATE TABLE – Remove all data (keep structure)
TRUNCATE TABLE Student;

-- 7️⃣ RENAME TABLE – Rename the table
RENAME TABLE Student TO Student_Info;

-- 8️⃣ DROP TABLE – Delete the table completely
DROP TABLE Student_Info;
