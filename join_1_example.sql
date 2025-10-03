CREATE TABLE courses (
    course_id text PRIMARY KEY,
    course_name VARCHAR NOT NULL,
    duration_months INT
)

INSERT INTO courses (course_id,course_name, duration_months)
VALUES 
('M1','Mathematics', 6),
('P1','Physics', 5),
('C1','Chemistry', 6),
('B1','Biology', 4),
('CS1','Computer Science', 8)

select * from courses

drop table courses


CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR NOT NULL,
    age INT,
    course_id text REFERENCES courses(course_id)
)

INSERT INTO students (student_name, age, course_id)
VALUES
('ARPIT KALE', 20, 'M1'),
('VINAYAK JADHAV', 22, 'P1'),
('PARTH JADHAV', 19, 'M1'),
('MAHESH BHAMBARE', 21, 'C1'),
('SHRITEJ BACHHUWAR', 23, 'P1'),
('AMEY KAMBLI', 20, 'M1'),
('TANUSHRI KELKAR', 22, 'C1'),
('SAGAR SIR ROKDE', 21, 'P1'),
('ABHISHEK YADHAV', 19, 'B1'),
('PIYUSH MANDLIK', 22, 'CS1'),
('AAYUSH YADAV', 20, 'P1'),
('KOMAL PATIL', 21, 'M1'),
('ROHIT KALE', 23, 'C1'),
('SUYOG ZATALE', 22, 'B1'),
('DIP GAWANDE', 20, 'CS1'),
('SHAH RUKH KHAN', 21, 'M1'),
('AKSHAY KUMAR', 19, 'B1'),
('RATISH NANNIR', 22, 'CS1'),
('DAKSHATA BHOIR', 21, 'C1'),
('SAMARTH JOSHI', 20, 'P1')


select * from students

drop table students

SELECT s.student_name, s.age, c.course_name
FROM students s
JOIN courses c ON s.course_id = c.course_id;

