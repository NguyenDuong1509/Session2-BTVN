--Yêu cầu 1
CREATE DATABASE UniversityDB;
//Yêu cầu 2
CREATE SCHEMA university;
--Yêu cầu 3
CREATE TABLE university.Students (
	student_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	email VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE university.Courses (
	student_id SERIAL PRIMARY KEY,
	course_name VARCHAR(100) NOT NULL,
	credits INT
);
CREATE TABLE university.Enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    FOREIGN KEY (student_id) REFERENCES university.Students(student_id),
    FOREIGN KEY (course_id) REFERENCES university.Courses(course_id)
);
--Yêu cầu 4
SELECT datname FROM pg_database;
SELECT schema_name FROM information_schema.schemata;
SELECT column_name, data_type, character_maximum_length, is_nullable 
FROM information_schema.columns 
WHERE table_schema = 'university' AND table_name = 'Students';

SELECT column_name, data_type, character_maximum_length, is_nullable 
FROM information_schema.columns 
WHERE table_schema = 'university' AND table_name = 'Courses';

SELECT column_name, data_type, character_maximum_length, is_nullable 
FROM information_schema.columns 
WHERE table_schema = 'university' AND table_name = 'Enrollments';

