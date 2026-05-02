DROP DATABASE IF EXISTS edupro;
CREATE DATABASE edupro;
USE edupro;

CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    salary DECIMAL(10,2)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id INT,
    credits INT,
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(5,2)
);

INSERT INTO teachers VALUES
(1,'Nguyen Van A',10000000),
(2,'Tran Thi B',12000000),
(3,'Le Van C',11000000);

INSERT INTO courses VALUES
(1,'IT Basic',1,3,500000),
(2,'Advanced IT',1,4,700000),
(3,'Lập trình Web',2,3,600000),
(4,'Math',3,3,450000),
(5,'Physics',3,3,500000),
(6,'Self Study',NULL,2,300000);

INSERT INTO students VALUES
(1,'Student 1','2005-01-01','Male'),
(2,'Student 2','2005-02-02','Female'),
(3,'Student 3','2005-03-03','Male'),
(4,'Student 4','2005-04-04','Female'),
(5,'Student 5','2005-05-05','Male'),
(6,'Student 6','2005-06-06','Female'),
(7,'Student 7','2005-07-07','Male'),
(8,'Student 8','2005-08-08','Female'),
(9,'Student 9','2005-09-09','Male'),
(10,'Student 10','2005-10-10','Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-06-01',8.5),
(2,1,'2025-06-01',7.0),
(3,2,'2025-06-02',9.0),
(4,2,'2025-06-02',NULL),
(5,3,'2025-06-03',6.5),
(6,3,'2025-06-03',7.5),
(7,4,'2025-06-04',8.0),
(8,4,'2025-06-04',NULL),
(9,5,'2025-06-05',9.5),
(10,5,'2025-06-05',8.0),
(1,3,'2025-06-06',7.5),
(2,3,'2025-06-06',6.0),
(3,3,'2025-06-07',8.5),
(4,3,'2025-06-07',7.0),
(5,6,'2025-06-08',6.5);

SELECT t.full_name, COUNT(c.id) AS so_khoa_hoc
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT c.course_name, SUM(c.tuition_fee) AS tong_doanh_thu
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name;

SELECT s.full_name, COUNT(e.course_id) AS so_mon
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT c.course_name, AVG(e.score) AS diem_trung_binh
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5;