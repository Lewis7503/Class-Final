CREATE DATABASE IF NOT EXISTS StudentParentDB;
USE StudentParentDB;

DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student_Major;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Major;
DROP TABLE IF EXISTS Final_bill;
DROP TABLE IF EXISTS Anticipated_bill;
DROP TABLE IF EXISTS Parnet_Permissions;
DROP TABLE IF EXISTS Parent_Permissions;
DROP TABLE IF EXISTS Parent_Student_Connection;
DROP TABLE IF EXISTS Parent_Info;
DROP TABLE IF EXISTS Awarded;
DROP TABLE IF EXISTS Price;
DROP TABLE IF EXISTS Student_Courses;
DROP TABLE IF EXISTS Anticipated;
DROP TABLE IF EXISTS Bill;
DROP TABLE IF EXISTS Semester;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_code INT UNIQUE NOT NULL,
    course_name VARCHAR(45),
    total_seats INT,
    credit_hours INT
);

CREATE TABLE Major (
    major_id INT PRIMARY KEY,
    major_name VARCHAR(45)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_status VARCHAR(30),
    credits INT,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Student_Major (
    student_id INT PRIMARY KEY,
    major_id INT,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(major_id) REFERENCES Major(major_id)
);

CREATE TABLE Semester (
    semester_id INT PRIMARY KEY AUTO_INCREMENT,
    semester VARCHAR(15) NOT NULL,
    semester_year YEAR NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

CREATE TABLE Parent_Info (
    parent_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    email VARCHAR(80)
);

CREATE TABLE Parent_Student_Connection (
    link_id INT PRIMARY KEY AUTO_INCREMENT,
    parent_id INT NOT NULL,
    student_id INT NOT NULL,
    FOREIGN KEY(parent_id) REFERENCES Parent_Info(parent_id),
    FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

CREATE TABLE Parent_Permissions (
    permission_id INT PRIMARY KEY AUTO_INCREMENT,
    link_id INT NOT NULL,
    granted BOOLEAN NOT NULL,
    FOREIGN KEY(link_id) REFERENCES Parent_Student_Connection(link_id)
);

CREATE TABLE Bill (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    generated_date DATE NOT NULL,
    due_date DATE NOT NULL,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(semester_id) REFERENCES Semester(semester_id)
);

CREATE TABLE Anticipated (
    anticipated_id INT PRIMARY KEY AUTO_INCREMENT,
    federal_aid DECIMAL(10,2) NOT NULL,
    outside_aid DECIMAL(10,2) NOT NULL,
    scholarships DECIMAL(10,2) NOT NULL,
    anticipated_total DECIMAL(10,2) NOT NULL,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    aid_status VARCHAR(30) NOT NULL,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(semester_id) REFERENCES Semester(semester_id)
);

CREATE TABLE Student_Courses (
    classes_id INT PRIMARY KEY AUTO_INCREMENT,
    registered INT NOT NULL,
    attended INT NOT NULL,
    registered_credits INT NOT NULL,
    attended_credits INT NOT NULL,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(semester_id) REFERENCES Semester(semester_id)
);

CREATE TABLE Price (
    price_id INT PRIMARY KEY AUTO_INCREMENT,
    per_credit DECIMAL(10,2) NOT NULL,
    total_registered_credits_price DECIMAL(10,2) NOT NULL,
    total_attended_credits_price DECIMAL(10,2) NOT NULL,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(semester_id) REFERENCES Semester(semester_id)
);

CREATE TABLE Awarded (
    awarded_id INT PRIMARY KEY AUTO_INCREMENT,
    federal_aid DECIMAL(10,2) NOT NULL,
    outside_aid DECIMAL(10,2) NOT NULL,
    scholarships DECIMAL(10,2) NOT NULL,
    awarded_total DECIMAL(10,2) NOT NULL,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(semester_id) REFERENCES Semester(semester_id)
);

CREATE TABLE Anticipated_bill (
    anticipated_aid_id INT PRIMARY KEY AUTO_INCREMENT,
    bill_id INT NOT NULL,
    anticipated_aid_total DECIMAL(10,2) NOT NULL,
    total_registered_credits_price DECIMAL(10,2) NOT NULL,
    fees DECIMAL(10,2) NOT NULL,
    anticipated_balance DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(bill_id) REFERENCES Bill(bill_id)
);

CREATE TABLE Final_bill (
    final_bill_id INT PRIMARY KEY AUTO_INCREMENT,
    bill_id INT NOT NULL,
    total_attended_credits_price DECIMAL(10,2) NOT NULL,
    awarded_aid_total DECIMAL(10,2) NOT NULL,
    fees DECIMAL(10,2) NOT NULL,
    final_balance DECIMAL(10,2) NOT NULL,
    student_paid DECIMAL(10,2),
    returned_to_student DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(bill_id) REFERENCES Bill(bill_id)
);

INSERT IGNORE INTO Semester (Semester_id, Semester, Semester_Year, Start_date, End_date) VALUES
(1, 'Fall', 2026, '2026-08-24', '2026-12-11'),
(2, 'Spring', 2027, '2027-01-18', '2027-05-07');

INSERT IGNORE INTO Bill (Bill_id, Student_id, Semester_id, Generated_date, Due_date) VALUES
(1001, 1, 1, '2026-07-15', '2026-08-15'),
(1002, 2, 1, '2026-07-15', '2026-08-15'),
(1003, 3, 1, '2026-07-15', '2026-08-15'),
(1004, 1, 2, '2026-12-01', '2027-01-10');

INSERT IGNORE INTO Anticipated (Anticipated_id, Federal_Aid, Outside_Aid, Scholarships, Anticipated_total, Student_id, Semester_id, status) VALUES
(1, 3500.00, 500.00, 1500.00, 5500.00, 1, 1, 'Pending'),
(2, 2000.00, 0.00, 1000.00, 3000.00, 2, 1, 'Review'),
(3, 0.00, 1000.00, 2500.00, 3500.00, 3, 1, 'Pending'),
(4, 3500.00, 500.00, 1500.00, 5500.00, 1, 2, 'Accepted');

INSERT IGNORE INTO Student_Courses (Class_id, Registered, Attended, Registered_Credits, Attended_credits, Student_id, Semester_id) VALUES
(1, 1, 1, 4, 4, 1, 1),
(2, 1, 1, 4, 4, 1, 1),
(3, 1, 1, 4, 4, 1, 1),
(4, 1, 0, 3, 0, 1, 1),
(5, 1, 1, 3, 3, 2, 1),
(6, 1, 1, 3, 3, 2, 1),
(7, 1, 1, 3, 3, 3, 1),
(8, 1, 1, 4, 4, 3, 1),
(9, 1, 1, 3, 3, 1, 2),
(10, 1, 1, 4, 4, 1, 2);

#Student 1 (Fall 2026): 15 registered credits (12 attended) @ $450.00/credit
#Student 2 (Fall 2026): 6 registered credits (6 attended) @ $450.00/credit
#Student 3 (Fall 2026): 7 registered credits (7 attended) @ $450.00/credit
#Student 1 (Spring 2027): 7 registered credits (7 attended) @ $460.00/credit
INSERT IGNORE INTO Price (Price_id, Per_credit, Total_Registered_Credits_price, Total_Attended_credits_price, Student_id, Semester_id) VALUES
(1, 450.00, 6750.00, 5400.00, 1, 1),
(2, 450.00, 2700.00, 2700.00, 2, 1),
(3, 450.00, 3150.00, 3150.00, 3, 1),
(4, 460.00, 3220.00, 3220.00, 1, 2);

INSERT IGNORE INTO Awarded (Awarded_id, Fed_Aid, Outside_Aid, Scholarships, Awarded_total, Student_id, Semester_id) VALUES
(1, 3500.00, 500.00, 1500.00, 5500.00, 101, 1),
(2, 2000.00, 0.00, 1000.00, 3000.00, 102, 1),
(3, 0.00, 1000.00, 2500.00, 3500.00, 103, 1),
(4, 3500.00, 500.00, 1500.00, 5500.00, 101, 2);

# Anticipated_Bill = (Total_Registered_Credits_price + Fees) - Anticipated_aid_total
INSERT IGNORE INTO Anticipated_Bill (Anticipated_aid_id, Anticipated_aid_total, Total_Registered_Credits_price, Fees, Student_id, Semester_id, Anticipated_balance, Bill_id) VALUES
(1, 5500.00, 6750.00, 350.00, 1, 1, 1600.00, 1001),
(2, 3000.00, 2700.00, 200.00, 2, 1, -100.00, 1002),
(3, 3500.00, 3150.00, 250.00, 3, 1, -100.00, 1003),
(4, 5500.00, 3220.00, 350.00, 1, 2, -1930.00, 1004);

# Final_balance = (Total_Attended_Credits_price + Fees) - Awarded_aid_total - Student_paid + Returned_to_student
INSERT IGNORE INTO Final_Bill (Final_bill_id, Awarded_aid_total, Total_Attended_Credits_price, Fees, Student_paid, Returned_to_student, Final_balance, Student_id, Semester_id, Bill_id) VALUES
(1, 5500.00, 5400.00, 350.00, 1600.00, 1350.00, 0.00, 1, 1, 1001),
(2, 3000.00, 2700.00, 200.00, 0.00, 100.00, 0.00, 2, 1, 1002),
(3, 3500.00, 3150.00, 250.00, 0.00, 100.00, 0.00, 3, 1, 1003),
(4, 5500.00, 3220.00, 350.00, 0.00, 1930.00, 0.00, 1, 2, 1004);
