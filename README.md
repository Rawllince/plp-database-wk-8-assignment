README for Student Records Database

Introduction

The Student Records Database is designed to manage and track the information of students, instructors, courses, and enrollments at an educational institution. This structured database allows administrators to effectively handle various operations related to student enrollment, course management, instructor details, and more.
Objectives


Store student, instructor, and course information.

Manage enrollments to track which students are enrolled in which courses.

Generate reports on enrollment statistics, course loads, and student performance.


Database Structure

1. Database Creation

The database is created as student_records and all prior tables are dropped if they exist to ensure a clean setup.
CREATE DATABASE IF NOT EXISTS student_records;
USE student_records;

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Instructors;

2. Tables

a. Students Table


Attributes: 

student_id: Unique identifier for each student (auto-incremented).

first_name, last_name, email: Basic identifiable information.

date_of_birth: Student's birthday.

enrollment_date: Date when the student enrolls.

phone: Contact number.

address: Residential address.

status: Enrollment status (Active, Inactive, Graduated).




b. Instructors Table


Attributes: 

instructor_id: Unique identifier (auto-incremented).

first_name, last_name, email: Basic identifiable information.

hire_date: Date when the instructor was hired.

phone: Contact number.

department: Academic department.

salary: Instructor's salary.




c. Courses Table


Attributes: 

course_id: Unique identifier (auto-incremented).

course_name, course_code: Descriptive information about the course.

credits: Number of credits awarded for completing the course (must be > 0).

instructor_id: ID of the instructor teaching the course (foreign key).

semester: Academic term for the course.

max_students: Maximum allowable students in the course.

course_description: Brief description of the course.




d. Enrollments Table (Many-to-Many Relationship)


Attributes: 

enrollment_id: Unique identifier for each enrollment (auto-incremented).

student_id: ID referencing a student (foreign key).

course_id: ID referencing a course (foreign key).

enrollment_date: Date of enrollment.

grade: Student's grade received in the course.

status: Current status of the enrollment (Enrolled, Completed, Dropped, Failed).




3. Sample Data Insertion

The script includes sample records for instructors, courses, students, and their enrollments to facilitate testing and demonstration of functionalities.
4. Views

Two views are created to summarize information:
a. StudentEnrollmentSummary

Displays student details alongside their enrollment counts, total credits, and average GPA calculated based on predefined grades.
b. CourseEnrollmentCounts

Shows statistics for each course including the instructor’s name, number of enrolled students, and available spots.
5. Queries

Several queries are provided to test the functionality of the database:

List all students with enrollment counts.

Show course enrollment statistics.

Find students enrolled in Computer Science courses.

List students with completed courses and their grades.

Find instructors and their course loads.

Identify students who need to enroll in more courses (less than 3).


6. Indexing

Indexes are created on various columns to optimize the database performance for search queries, particularly on critical fields like email and course codes.
7. Completion Message

At the end of the script, a SELECT statement confirms the successful setup of the database