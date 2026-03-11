--Yêu cầu 1
CREATE DATABASE ElearningDB;

CREATE SCHEMA elearning;
--Yêu cầu 2
CREATE TABLE elearning.Students (
student_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE elearning.Instructors (
instructor_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE elearning.Courses (
course_id SERIAL PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
instructor_id INT NOT NULL,
FOREIGN KEY (instructor_id) REFERENCES elearning.Instructors(instructor_id)

);

CREATE TABLE elearning.Enrollments (
enrollment_id SERIAL PRIMARY KEY,
student_id INT NOT NULL,
FOREIGN KEY (student_id) REFERENCES elearning.Students(student_id),
course_id INT NOT NULL,
FOREIGN KEY (course_id) REFERENCES elearning.Courses(course_id),
enroll_date DATE NOT NULL

);

CREATE TABLE elearning.Assignments (
assignment_id SERIAL PRIMARY KEY,
course_id INT NOT NULL,
FOREIGN KEY (course_id) REFERENCES elearning.Courses(course_id),
title VARCHAR(100) NOT NULL,
due_date DATE NOT NULL

);

CREATE TABLE elearning.Submissions (
submission_id SERIAL PRIMARY KEY,
assignment_id INT NOT NULL,
FOREIGN KEY (assignment_id) REFERENCES elearning.Assignments(assignment_id),
student_id INT NOT NULL,
FOREIGN KEY (student_id) REFERENCES elearning.Students(student_id),
submission_date DATE NOT NULL,
grade DECIMAL(5,2) CHECK(grade >= 0 AND grade <= 100 )

);

