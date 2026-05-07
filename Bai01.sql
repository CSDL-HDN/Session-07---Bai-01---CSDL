CREATE DATABASE SS07_BAI01;
USE SS07_BAI01;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    instructor_id INT
);

INSERT INTO Courses VALUES (1, 'SQL Cơ bản', 500000, 5);
INSERT INTO Courses VALUES (2, 'Web Design', 500000, 3);
INSERT INTO Courses VALUES (3, 'Java Core', 700000, 2);

INSERT INTO Courses VALUES (4, 'SQL Nâng cao', 800000, 5);
INSERT INTO Courses VALUES (5, 'Database Design', 900000, 5);

-- SELECT title, price 
-- FROM Courses 
-- WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

-- Toán tử = là toán tử so sánh giá trị, chỉ trả về một giá trị duy nhất.

SELECT title, price 
FROM Courses 
WHERE price IN (
    SELECT DISTINCT price 
    FROM Courses 
    WHERE instructor_id = 5
);
-- sửa thành dùng in