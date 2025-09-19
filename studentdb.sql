-- STUDENT RECORDS DATABASE 

-- Create the database
CREATE DATABASE IF NOT EXISTS student_records;
USE student_records;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Instructors;

-- TABLE CREATION

-- Students table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE,
    enrollment_date DATE NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    status ENUM('Active', 'Inactive', 'Graduated') DEFAULT 'Active'
);

-- Instructors table
CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    phone VARCHAR(15),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Courses table
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL CHECK (credits > 0),
    instructor_id INT,
    semester VARCHAR(20),
    max_students INT DEFAULT 30,
    course_description TEXT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
        ON DELETE SET NULL
);

-- Many-to-Many: Students <-> Courses (Enrollments)
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    grade CHAR(20),
    status ENUM('Enrolled', 'Completed', 'Dropped', 'Failed') DEFAULT 'Enrolled',
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON DELETE CASCADE,
    UNIQUE(student_id, course_id)  -- Prevent duplicate enrollments
);

-- SAMPLE DATA INSERTION

-- Insert Instructors first (referenced by Courses)
INSERT INTO Instructors (first_name, last_name, email, hire_date, phone, department, salary) VALUES
('Dr. Sarah', 'Ouko', 'sarah.johnson@university.edu', '2020-01-15', '07258369', 'Computer Science', 75000.00),
('Prof. Michael', 'Wasonga', 'michaelwasonga@hotmail.com', '2018-08-20', '072563684', 'Mathematics', 68000.00),
('Dr. Emily', 'Matiangi', 'emily123@yahoo.com', '2019-03-10', '0711454785', 'Physics', 72000.00),
('Prof. Robert', 'Wambura', 'robertwambura@hotmail.com', '2017-09-05', '0742587961', 'Chemistry', 70000.00),
('Dr. Lisa', 'Andedo', 'lisaandedon@gmail.com', '2021-01-12', '0713654789', 'Biology', 69000.00);

-- Insert Courses
INSERT INTO Courses (course_name, course_code, credits, instructor_id, semester, max_students, course_description) VALUES
('Introduction to Programming', 'CS101', 3, 1, 'September 2024', 25, 'Basic programming concepts using Python'),
('Calculus I', 'MATH101', 4, 2, 'September 2024', 30, 'Differential and integral calculus'),
('Operating System', 'OS101', 4, 3, 'September 2024', 20, 'File Management'),
('Computer Repair and Maintainance', 'CRAM101', 3, 4, 'September 2024', 25, 'Basic principles of CRAM'),
('ICT fundermentals', 'ICTO101', 3, 5, 'September 2024', 30, 'Computer Hardware'),
('Data Structures', 'CS201', 3, 1, 'January 2025', 20, 'Advanced programming and data structures'),
('Calculus I', 'MATH201', 4, 2, 'January 2025', 25, 'Multivariable calculus and series'),
('Data Structures and algorithms', 'DSA201', 4, 4, 'January 2025', 18, 'Introduction to Data Structures and Algorithm');

-- Insert 10+ Students (learners)
INSERT INTO Students (first_name, last_name, email, date_of_birth, enrollment_date, phone, address, status) VALUES
('John', 'Otieno', 'johnotieno@gmail.com', '2002-03-15', '2024-08-25', '0724123765', 'Migori', 'Active'),
('Emma', 'Anyango', 'emmaanyango@gmail.com', '2003-07-22', '2024-08-25', '0783764563', 'Kisumu', 'Active'),
('Michael', 'Odoyo', 'michaelodoyo@hotmail.com', '2001-11-08', '2024-08-25', '0711234987', 'Homabay', 'Active'),
('Sarah', 'Salim', 'sarahm12@gmail.com', '2002-12-03', '2024-08-25', '0712098292', 'Mombasa', 'Active'),
('David', 'Mogaka', 'davidmogaka@gmail.com', '2003-04-18', '2024-08-25', '0713124786', 'Kisii', 'Active'),
('Jessica', 'Wambui', 'jessicawambui@hotmail.com', '2002-09-14', '2024-08-25', '0732135678', 'Kirinyaga', 'Active'),
('Christopher', 'Marangi', 'christopher@yahoo.com', '2001-06-27', '2024-08-25', '0724678009', 'Nyamira', 'Active'),
('Ashley', 'Wanja', 'ashleywanja@gmail.com', '2003-01-12', '2024-08-25', '0734987456', 'Kakamega', 'Active'),
('Matthew', 'Mavoko', 'matthewmavoko@yahoo.com', '2002-08-30', '2024-08-25', '0799768639', 'Kitui', 'Active'),
('Amanda', 'Tamara', 'amandatam@hotmail.com', '2003-05-16', '2024-08-25', '0725346736', 'Nairobi', 'Active'),
('James', 'Apondi', 'james123@gmail.com', '2001-10-09', '2024-08-25', '0724738764', 'Siaya', 'Active'),
('Megan', 'Moraa', 'megan@gmail.com', '2002-02-28', '2024-08-25', '0715487963', 'Nyamira', 'Active');

-- Insert Enrollments (students enrolled in courses)
INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade, status) VALUES
-- John Otieno enrollments
(1, 1, '2024-08-28', NULL, 'Enrolled'),
(1, 2, '2024-08-28', NULL, 'Enrolled'),
(1, 3, '2024-08-28', NULL, 'Enrolled'),

-- Emma Anyango enrollments
(2, 1, '2024-08-28', NULL, 'Enrolled'),
(2, 4, '2024-08-28', NULL, 'Enrolled'),
(2, 5, '2024-08-28', NULL, 'Enrolled'),

-- Michael Odoyo enrollments
(3, 2, '2024-08-28', 'A-', 'Completed'),
(3, 3, '2024-08-28', NULL, 'Enrolled'),
(3, 6, '2024-08-28', NULL, 'Enrolled'),

-- Sarah Salim enrollments
(4, 1, '2024-08-28', NULL, 'Enrolled'),
(4, 5, '2024-08-28', NULL, 'Enrolled'),
(4, 4, '2024-08-28', NULL, 'Enrolled'),

-- David Mogaka enrollments
(5, 2, '2024-08-28', NULL, 'Enrolled'),
(5, 7, '2024-08-28', NULL, 'Enrolled'),

-- Jessica Wambui enrollments
(6, 1, '2024-08-28', 'B+', 'Completed'),
(6, 4, '2024-08-28', NULL, 'Enrolled'),
(6, 8, '2024-08-28', NULL, 'Enrolled'),

-- Christopher Marangi enrollments
(7, 2, '2024-08-28', NULL, 'Enrolled'),
(7, 3, '2024-08-28', NULL, 'Enrolled'),

-- Ashley Wanja enrollments
(8, 5, '2024-08-28', NULL, 'Enrolled'),
(8, 4, '2024-08-28', 'A', 'Completed'),

-- Matthew Mavoko enrollments
(9, 1, '2024-08-28', NULL, 'Enrolled'),
(9, 2, '2024-08-28', NULL, 'Enrolled'),
(9, 6, '2024-08-28', NULL, 'Enrolled'),

-- Amanda Tamara enrollments
(10, 3, '2024-08-28', NULL, 'Enrolled'),
(10, 5, '2024-08-28', NULL, 'Enrolled'),

-- James Apondi enrollments
(11, 1, '2024-08-28', 'B', 'Completed'),
(11, 7, '2024-08-28', NULL, 'Enrolled'),

-- Megan Moraa enrollments
(12, 4, '2024-08-28', NULL, 'Enrolled'),
(12, 5, '2024-08-28', NULL, 'Enrolled');

-- QUERIES AND VIEWS

-- Create a view for student enrollment summary
CREATE VIEW StudentEnrollmentSummary AS
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    COUNT(e.enrollment_id) AS total_courses,
    SUM(c.credits) AS total_credits,
    AVG(CASE 
        WHEN e.grade = 'MASTERY' THEN 80 -- means 80 and above
        WHEN e.grade = 'PROFICIENCY' THEN 60 -- means 60 and above
        WHEN e.grade = 'COMPETENT' THEN 40 -- means 40 and above
        WHEN e.grade = 'INCOMPETENT' THEN 30 -- means 30 and below
       
        ELSE NULL
    END) AS gpa
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.first_name, s.last_name, s.email;

-- Create a view for course enrollment counts
CREATE VIEW CourseEnrollmentCounts AS
SELECT 
    c.course_id,
    c.course_name,
    c.course_code,
    c.credits,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    COUNT(e.enrollment_id) AS enrolled_students,
    c.max_students,
    (c.max_students - COUNT(e.enrollment_id)) AS available_spots
FROM Courses c
LEFT JOIN Instructors i ON c.instructor_id = i.instructor_id
LEFT JOIN Enrollments e ON c.course_id = e.course_id AND e.status = 'Enrolled'
GROUP BY c.course_id, c.course_name, c.course_code, c.credits, i.first_name, i.last_name, c.max_students;

-- QUERIES TO TEST THE DATABASE

-- Query 1: List all students with their enrollment count
SELECT * FROM StudentEnrollmentSummary ORDER BY student_name;

-- Query 2: Show course enrollment statistics
SELECT * FROM CourseEnrollmentCounts ORDER BY course_name;

-- Query 3: Find students enrolled in Computer Science courses
SELECT DISTINCT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    c.course_name,
    c.course_code
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_code LIKE 'CS%'
ORDER BY student_name, c.course_code;

-- Query 4: List students with completed courses and grades
SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    c.course_code,
    e.grade,
    c.credits
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE e.status = 'Completed' AND e.grade IS NOT NULL
ORDER BY student_name, c.course_code;

-- Query 5: Find instructors and their course loads
SELECT 
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    i.department,
    COUNT(c.course_id) AS courses_taught,
    SUM(CASE WHEN e.enrollment_id IS NOT NULL THEN 1 ELSE 0 END) AS total_students
FROM Instructors i
LEFT JOIN Courses c ON i.instructor_id = c.instructor_id
LEFT JOIN Enrollments e ON c.course_id = e.course_id AND e.status = 'Enrolled'
GROUP BY i.instructor_id, i.first_name, i.last_name, i.department
ORDER BY instructor_name;

-- Query 6: Students who need to enroll in more courses (less than 3 courses)
SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    COUNT(e.enrollment_id) AS current_courses
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id AND e.status = 'Enrolled'
GROUP BY s.student_id, s.first_name, s.last_name, s.email
HAVING COUNT(e.enrollment_id) < 3
ORDER BY current_courses, student_name;

-- INDEXES FOR BETTER PERFORMANCE

CREATE INDEX idx_students_email ON Students(email);
CREATE INDEX idx_students_name ON Students(last_name, first_name);
CREATE INDEX idx_courses_code ON Courses(course_code);
CREATE INDEX idx_enrollments_student ON Enrollments(student_id);
CREATE INDEX idx_enrollments_course ON Enrollments(course_id);
CREATE INDEX idx_enrollments_status ON Enrollments(status);

-- END OF SCRIPT

-- Display completion message
SELECT 'Student Records Database setup completed successfully!' AS message;