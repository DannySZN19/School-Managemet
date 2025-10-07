

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    date_of_birth DATE, 
    enrollment_date DATE,
    major VARCHAR
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR,
    credits INT,
    department VARCHAR
);

CREATE TABLE instructors (
    instructor_id SERIAL PRIMARY KEY,
    first_name VARCHAR,
    last_name VARCHAR,
    hire_date DATE,
    department VARCHAR
);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR,
    year INT,
    grade VARCHAR
);

-- 2️⃣ INSERT RECORDS INTO STUDENTS
INSERT INTO students (first_name, last_name, date_of_birth, enrollment_date, major) VALUES
('John', 'Smith', '2001-04-15', '2020-09-01', 'Computer Science'),
('Mary', 'Johnson', '2000-11-22', '2019-09-01', 'Business Administration'),
('Alex', 'Brown', '2002-06-10', '2021-09-01', 'Mechanical Engineering'),
('Sarah', 'Davis', '1999-12-05', '2018-09-01', 'Psychology'),
('James', 'Wilson', '2001-02-18', '2020-09-01', 'Mathematics'),
('Emily', 'Taylor', '2003-01-25', '2022-09-01', 'Nursing'),
('Michael', 'Anderson', '2000-08-30', '2019-09-01', 'Economics'),
('Jessica', 'Thomas', '2002-09-12', '2021-09-01', 'Information Technology'),
('David', 'Moore', '2001-03-02', '2020-09-01', 'Architecture'),
('Sophia', 'Martin', '2003-07-20', '2022-09-01', 'Biology');


-- 3️⃣ INSERT RECORDS INTO COURSES
INSERT INTO courses (course_name, credits, department) VALUES
('Database Systems', 3, 'Computer Science'),
('Microeconomics', 3, 'Economics'),
('Engineering Mechanics', 4, 'Mechanical Engineering'),
('Introduction to Psychology', 3, 'Psychology'),
('Calculus II', 4, 'Mathematics'),
('Human Anatomy', 3, 'Nursing'),
('Web Development', 3, 'Information Technology'),
('Business Ethics', 3, 'Business Administration');


-- 4️⃣ INSERT RECORDS INTO INSTRUCTORS
INSERT INTO instructors (first_name, last_name, hire_date, department) VALUES
('Robert', 'Miller', '2015-08-20', 'Computer Science'),
('Linda', 'Garcia', '2010-06-10', 'Economics'),
('Thomas', 'Lee', '2018-01-15', 'Mechanical Engineering'),
('Patricia', 'Hernandez', '2012-09-05', 'Psychology'),
('William', 'Clark', '2016-11-01', 'Mathematics');


-- 5️⃣ INSERT RECORDS INTO ENROLLMENTS (20 TOTAL)
INSERT INTO enrollments (student_id, course_id, semester, year, grade) VALUES
(1, 1, 'Fall', 2020, 'A'),
(1, 5, 'Spring', 2021, 'B'),
(2, 8, 'Fall', 2019, 'A'),
(2, 2, 'Spring', 2020, 'B'),
(3, 3, 'Fall', 2021, 'B'),
(3, 1, 'Spring', 2022, 'A'),
(4, 4, 'Fall', 2018, 'A'),
(4, 5, 'Spring', 2019, 'C'),
(5, 5, 'Fall', 2020, 'A'),
(5, 1, 'Spring', 2021, 'A'),
(6, 6, 'Fall', 2022, 'B'),
(6, 4, 'Spring', 2023, 'A'),
(7, 2, 'Fall', 2019, 'C'),
(7, 8, 'Spring', 2020, 'B'),
(8, 7, 'Fall', 2021, 'A'),
(8, 1, 'Spring', 2022, 'A'),
(9, 5, 'Fall', 2020, 'B'),
(9, 3, 'Spring', 2021, 'B'),
(10, 6, 'Fall', 2022, 'A'),
(10, 4, 'Spring', 2023, 'A');


--8 Select all students
select * from students;

--9 Find all courses with more than 3Credits
select * from courses
where credits > 3;

--10 Find all instructors in a particular department
select * from instructors
where department = 'Mathematics';