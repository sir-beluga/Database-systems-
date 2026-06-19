CREATE DATABASE LMS_DB;
USE LMS_DB;

CREATE TABLE Students (
 student_id INT PRIMARY KEY,
 first_name VARCHAR(50),
 last_name VARCHAR(50),
 email VARCHAR(100),
 registration_date DATE,
 country VARCHAR(50)
);

CREATE TABLE Instructors (
 instructor_id INT PRIMARY KEY,
 instructor_name VARCHAR(100),
 specialization VARCHAR(100),
 joining_date DATE
);

CREATE TABLE Courses (
 course_id INT PRIMARY KEY,
 course_name VARCHAR(100),
 category VARCHAR(50),
 course_fee DECIMAL(10,2),
 instructor_id INT,
 FOREIGN KEY (instructor_id)
 REFERENCES Instructors(instructor_id)
);

CREATE TABLE Enrollments (
 enrollment_id INT PRIMARY KEY,
 student_id INT,
 course_id INT,
 enrollment_date DATE,
 completion_status VARCHAR(20),
 FOREIGN KEY (student_id)
 REFERENCES Students(student_id),
 FOREIGN KEY (course_id)
 REFERENCES Courses(course_id)
);

CREATE TABLE Assignments (
 assignment_id INT PRIMARY KEY,
 course_id INT,
 assignment_title VARCHAR(100),
 max_marks INT,
 due_date DATE,
 FOREIGN KEY (course_id)
 REFERENCES Courses(course_id)
);

CREATE TABLE Assignment_Submissions (
 submission_id INT PRIMARY KEY,
 assignment_id INT,
 student_id INT,
 marks_obtained INT,
 submission_date DATE,
 FOREIGN KEY (assignment_id)
 REFERENCES Assignments(assignment_id),
 FOREIGN KEY (student_id)
 REFERENCES Students(student_id)
);

CREATE TABLE Payments (
 payment_id INT PRIMARY KEY,
 student_id INT,
 amount_paid DECIMAL(10,2),
 payment_date DATE,
 payment_method VARCHAR(20),
 FOREIGN KEY (student_id)
 REFERENCES Students(student_id)
);

-- insert std

INSERT INTO Students VALUES
(101, 'Emma', 'Johnson', 'emma.johnson@email.com', '2025-01-15', 'United States'),
(102, 'Liam', 'Smith', 'liam.smith@email.com', '2025-01-20', 'Canada'),
(103, 'Olivia', 'Williams', 'olivia.williams@email.com', '2025-02-01', 'United Kingdom'),
(104, 'Noah', 'Brown', 'noah.brown@email.com', '2025-02-05', 'Australia'),
(105, 'Ava', 'Jones', 'ava.jones@email.com', '2025-02-10', 'United States'),
(106, 'James', 'Garcia', 'james.garcia@email.com', '2025-02-15', 'Mexico'),
(107, 'Mia', 'Miller', 'mia.miller@email.com', '2025-02-20', 'Canada'),
(108, 'Benjamin', 'Davis', 'ben.davis@email.com', '2025-03-01', 'United Kingdom'),
(109, 'Charlotte', 'Rodriguez', 'charlotte.r@email.com', '2025-03-05', 'Spain'),
(110, 'Lucas', 'Martinez', 'lucas.martinez@email.com', '2025-03-10', 'Argentina'),
(111, 'Amelia', 'Hernandez', 'amelia.hernandez@email.com', '2025-03-15', 'United States'),
(112, 'Henry', 'Lopez', 'henry.lopez@email.com', '2025-03-20', 'Mexico'),
(113, 'Sophia', 'Gonzalez', 'sophia.gonzalez@email.com', '2025-04-01', 'Colombia'),
(114, 'Alexander', 'Wilson', 'alex.wilson@email.com', '2025-04-05', 'Canada'),
(115, 'Isabella', 'Anderson', 'isabella.anderson@email.com', '2025-04-10', 'United States'),
(116, 'Michael', 'Thomas', 'michael.thomas@email.com', '2025-04-15', 'United Kingdom'),
(117, 'Ella', 'Taylor', 'ella.taylor@email.com', '2025-04-20', 'Australia'),
(118, 'Daniel', 'Moore', 'daniel.moore@email.com', '2025-05-01', 'United States'),
(119, 'Grace', 'Jackson', 'grace.jackson@email.com', '2025-05-05', 'Canada'),
(120, 'Matthew', 'Martin', 'matthew.martin@email.com', '2025-05-10', 'United Kingdom'),
(121, 'Abigail', 'Lee', 'abigail.lee@email.com', '2025-05-15', 'South Korea'),
(122, 'Ethan', 'Perez', 'ethan.perez@email.com', '2025-05-20', 'United States'),
(123, 'Emily', 'Thompson', 'emily.thompson@email.com', '2025-06-01', 'Australia'),
(124, 'David', 'White', 'david.white@email.com', '2025-06-05', 'Canada'),
(125, 'Elizabeth', 'Harris', 'elizabeth.harris@email.com', '2025-06-10', 'United Kingdom');

--

INSERT INTO Instructors VALUES
(201, 'Dr. Sarah Chen', 'Data Science & Machine Learning', '2023-01-10'),
(202, 'Prof. Michael O''Brien', 'Software Engineering', '2023-02-15'),
(203, 'Dr. Priya Patel', 'Cybersecurity', '2023-03-01'),
(204, 'Prof. James Wilson', 'Web Development', '2023-04-10'),
(205, 'Dr. Maria Garcia', 'Database Management', '2023-05-15'),
(206, 'Prof. David Kim', 'Cloud Computing', '2023-06-20'),
(207, 'Dr. Lisa Thompson', 'Artificial Intelligence', '2023-07-01'),
(208, 'Prof. Robert Johnson', 'Mobile App Development', '2023-08-15'),
(209, 'Dr. Emily Davis', 'Blockchain Technology', '2024-01-10'),
(210, 'Prof. Ahmed Hassan', 'DevOps & Agile', '2024-02-01');

-- 

INSERT INTO Courses VALUES
(301, 'Python Programming Masterclass', 'Programming', 499.99, 201),
(302, 'Web Development with React', 'Web Development', 599.99, 204),
(303, 'Data Science Fundamentals', 'Data Science', 699.99, 201),
(304, 'Cybersecurity Essentials', 'Security', 549.99, 203),
(305, 'Advanced Database Management', 'Database', 449.99, 205),
(306, 'AWS Cloud Practitioner', 'Cloud Computing', 649.99, 206),
(307, 'Machine Learning A-Z', 'Data Science', 799.99, 201),
(308, 'JavaScript Complete Guide', 'Programming', 399.99, 204),
(309, 'Mobile App Development with Flutter', 'Mobile Development', 599.99, 208),
(310, 'Blockchain and Cryptocurrency', 'Blockchain', 749.99, 209),
(311, 'DevOps with Docker & Kubernetes', 'DevOps', 699.99, 210),
(312, 'Artificial Intelligence Foundations', 'AI', 799.99, 207),
(313, 'SQL for Data Analysis', 'Database', 349.99, 205),
(314, 'Responsive Web Design', 'Web Development', 399.99, 204),
(315, 'Java Programming for Beginners', 'Programming', 449.99, 202),
(316, 'Cloud Security', 'Security', 599.99, 206),
(317, 'Data Visualization with Tableau', 'Data Science', 499.99, 201),
(318, 'Agile Project Management', 'Management', 449.99, 210);

--

INSERT INTO Enrollments VALUES
(4001, 101, 301, '2025-01-20', 'Completed'),
(4002, 101, 303, '2025-02-01', 'Completed'),
(4003, 101, 307, '2025-03-01', 'In Progress'),
(4004, 102, 302, '2025-01-25', 'Completed'),
(4005, 102, 308, '2025-02-15', 'In Progress'),
(4006, 103, 301, '2025-02-05', 'Completed'),
(4007, 103, 305, '2025-03-01', 'In Progress'),
(4008, 104, 306, '2025-02-10', 'Completed'),
(4009, 104, 311, '2025-03-15', 'In Progress'),
(4010, 105, 303, '2025-02-15', 'Completed'),
(4011, 105, 307, '2025-03-20', 'In Progress'),
(4012, 105, 312, '2025-04-01', 'Not Started'),
(4013, 106, 304, '2025-02-20', 'Completed'),
(4014, 106, 316, '2025-03-15', 'In Progress'),
(4015, 107, 302, '2025-02-25', 'Completed'),
(4016, 107, 309, '2025-03-10', 'In Progress'),
(4017, 108, 301, '2025-03-05', 'Completed'),
(4018, 108, 315, '2025-04-01', 'In Progress'),
(4019, 109, 305, '2025-03-10', 'Completed'),
(4020, 109, 313, '2025-04-05', 'In Progress'),
(4021, 110, 306, '2025-03-15', 'Completed'),
(4022, 110, 310, '2025-04-10', 'In Progress'),
(4023, 111, 303, '2025-03-20', 'Completed'),
(4024, 111, 307, '2025-04-15', 'In Progress'),
(4025, 111, 317, '2025-05-01', 'Not Started'),
(4026, 112, 304, '2025-03-25', 'Completed'),
(4027, 112, 308, '2025-04-20', 'In Progress'),
(4028, 113, 301, '2025-04-05', 'Completed'),
(4029, 113, 305, '2025-05-01', 'In Progress'),
(4030, 114, 302, '2025-04-10', 'Completed'),
(4031, 114, 309, '2025-05-05', 'In Progress'),
(4032, 115, 303, '2025-04-15', 'Completed'),
(4033, 115, 307, '2025-05-10', 'In Progress'),
(4034, 115, 312, '2025-06-01', 'Not Started'),
(4035, 116, 306, '2025-04-20', 'Completed'),
(4036, 116, 311, '2025-05-15', 'In Progress'),
(4037, 117, 304, '2025-05-01', 'Completed'),
(4038, 117, 316, '2025-06-01', 'In Progress'),
(4039, 118, 301, '2025-05-05', 'Completed'),
(4040, 118, 315, '2025-06-05', 'In Progress'),
(4041, 119, 303, '2025-05-10', 'Completed'),
(4042, 119, 313, '2025-06-10', 'In Progress'),
(4043, 120, 302, '2025-05-15', 'Completed'),
(4044, 120, 318, '2025-06-15', 'In Progress'),
(4045, 121, 307, '2025-05-20', 'Completed'),
(4046, 121, 310, '2025-06-20', 'In Progress'),
(4047, 122, 304, '2025-06-01', 'Completed'),
(4048, 122, 308, '2025-07-01', 'In Progress'),
(4049, 123, 305, '2025-06-05', 'Completed'),
(4050, 123, 317, '2025-07-05', 'In Progress'),
(4051, 124, 301, '2025-06-10', 'Completed'),
(4052, 124, 303, '2025-07-10', 'In Progress'),
(4053, 125, 306, '2025-06-15', 'Completed'),
(4054, 125, 311, '2025-07-15', 'In Progress');

-- 

INSERT INTO Assignments VALUES
(5001, 301, 'Python Basics - Variables & Data Types', 100, '2025-02-01'),
(5002, 301, 'Control Flow & Functions', 100, '2025-02-15'),
(5003, 301, 'Object-Oriented Programming in Python', 100, '2025-03-01'),
(5004, 302, 'HTML & CSS Fundamentals', 100, '2025-02-10'),
(5005, 302, 'JavaScript and DOM Manipulation', 100, '2025-02-25'),
(5006, 302, 'React Components & State Management', 100, '2025-03-15'),
(5007, 303, 'Data Analysis with Pandas', 100, '2025-03-01'),
(5008, 303, 'Data Visualization with Matplotlib', 100, '2025-03-20'),
(5009, 303, 'Statistical Analysis in Python', 100, '2025-04-10'),
(5010, 304, 'Network Security Fundamentals', 100, '2025-03-10'),
(5011, 304, 'Cryptography & Encryption', 100, '2025-03-25'),
(5012, 305, 'SQL Query Optimization', 100, '2025-03-15'),
(5013, 305, 'Database Design & Normalization', 100, '2025-04-05'),
(5014, 306, 'AWS EC2 & S3 Fundamentals', 100, '2025-03-01'),
(5015, 306, 'AWS VPC & Networking', 100, '2025-03-20'),
(5016, 307, 'Linear Regression Implementation', 100, '2025-04-01'),
(5017, 307, 'Classification Algorithms', 100, '2025-04-20'),
(5018, 308, 'JavaScript ES6+ Features', 100, '2025-03-05'),
(5019, 308, 'Asynchronous JavaScript', 100, '2025-03-25'),
(5020, 309, 'Flutter Widgets & Layouts', 100, '2025-03-20'),
(5021, 310, 'Blockchain Basics & Cryptography', 100, '2025-04-15'),
(5022, 311, 'Docker Containerization', 100, '2025-04-01'),
(5023, 312, 'AI Search Algorithms', 100, '2025-04-20'),
(5024, 313, 'Advanced SQL Queries', 100, '2025-04-10'),
(5025, 314, 'CSS Flexbox & Grid', 100, '2025-03-20'),
(5026, 315, 'Java OOP Fundamentals', 100, '2025-04-15'),
(5027, 316, 'Cloud Security Best Practices', 100, '2025-04-05'),
(5028, 317, 'Tableau Dashboard Creation', 100, '2025-05-01'),
(5029, 318, 'Agile Scrum Methodology', 100, '2025-05-15'),
(5030, 301, 'File Handling & Exception Management', 100, '2025-03-20'),
(5031, 302, 'API Integration with React', 100, '2025-04-01');

-- 

INSERT INTO Assignment_Submissions VALUES
(6001, 5001, 101, 92, '2025-02-01'),
(6002, 5002, 101, 88, '2025-02-15'),
(6003, 5003, 101, 95, '2025-03-01'),
(6004, 5001, 103, 87, '2025-02-02'),
(6005, 5002, 103, 91, '2025-02-16'),
(6006, 5001, 106, 78, '2025-02-03'),
(6007, 5004, 102, 94, '2025-02-10'),
(6008, 5005, 102, 89, '2025-02-25'),
(6009, 5006, 102, 92, '2025-03-15'),
(6010, 5004, 107, 85, '2025-02-12'),
(6011, 5005, 107, 90, '2025-02-26'),
(6012, 5007, 101, 93, '2025-03-01'),
(6013, 5008, 101, 96, '2025-03-20'),
(6014, 5007, 105, 88, '2025-03-02'),
(6015, 5008, 105, 91, '2025-03-21'),
(6016, 5007, 111, 84, '2025-03-03'),
(6017, 5009, 105, 90, '2025-04-10'),
(6018, 5009, 111, 82, '2025-04-12'),
(6019, 5010, 106, 86, '2025-03-10'),
(6020, 5011, 106, 90, '2025-03-25'),
(6021, 5010, 112, 79, '2025-03-12'),
(6022, 5012, 103, 88, '2025-03-15'),
(6023, 5013, 103, 92, '2025-04-05'),
(6024, 5012, 109, 85, '2025-03-16'),
(6025, 5013, 109, 89, '2025-04-06'),
(6026, 5014, 104, 91, '2025-03-01'),
(6027, 5015, 104, 94, '2025-03-20'),
(6028, 5014, 110, 87, '2025-03-03'),
(6029, 5015, 110, 90, '2025-03-22'),
(6030, 5016, 105, 88, '2025-04-01'),
(6031, 5017, 105, 85, '2025-04-20'),
(6032, 5016, 111, 92, '2025-04-02'),
(6033, 5017, 111, 89, '2025-04-21'),
(6034, 5018, 102, 93, '2025-03-05'),
(6035, 5019, 102, 90, '2025-03-25'),
(6036, 5018, 112, 86, '2025-03-06'),
(6037, 5019, 112, 88, '2025-03-26'),
(6038, 5020, 107, 89, '2025-03-20'),
(6039, 5020, 114, 92, '2025-03-22'),
(6040, 5021, 110, 87, '2025-04-15'),
(6041, 5021, 121, 85, '2025-04-16'),
(6042, 5022, 104, 90, '2025-04-01'),
(6043, 5022, 116, 88, '2025-04-02'),
(6044, 5023, 105, 86, '2025-04-20'),
(6045, 5023, 115, 91, '2025-04-22'),
(6046, 5024, 109, 94, '2025-04-10'),
(6047, 5024, 119, 89, '2025-04-12'),
(6048, 5025, 102, 88, '2025-03-20'),
(6049, 5025, 107, 85, '2025-03-22'),
(6050, 5026, 108, 90, '2025-04-15'),
(6051, 5026, 118, 87, '2025-04-16'),
(6052, 5027, 106, 86, '2025-04-05'),
(6053, 5027, 117, 91, '2025-04-06'),
(6054, 5028, 111, 93, '2025-05-01'),
(6055, 5028, 123, 88, '2025-05-02'),
(6056, 5029, 120, 90, '2025-05-15'),
(6057, 5029, 124, 87, '2025-05-16'),
(6058, 5030, 101, 94, '2025-03-20'),
(6059, 5030, 103, 89, '2025-03-22'),
(6060, 5030, 108, 92, '2025-03-21'),
(6061, 5031, 102, 91, '2025-04-01'),
(6062, 5031, 107, 88, '2025-04-02'),
(6063, 5003, 106, 83, '2025-03-03'),
(6064, 5006, 114, 90, '2025-03-17'),
(6065, 5009, 101, 95, '2025-04-10'),
(6066, 5011, 112, 87, '2025-03-27'),
(6067, 5016, 111, 90, '2025-04-03'),
(6068, 5017, 115, 88, '2025-04-23'),
(6069, 5020, 114, 93, '2025-03-24'),
(6070, 5021, 121, 90, '2025-04-17'),
(6071, 5022, 104, 92, '2025-04-03'),
(6072, 5023, 115, 87, '2025-04-24'),
(6073, 5024, 109, 91, '2025-04-14'),
(6074, 5025, 102, 90, '2025-03-24'),
(6075, 5026, 108, 89, '2025-04-18'),
(6076, 5027, 117, 92, '2025-04-08'),
(6077, 5028, 123, 90, '2025-05-05'),
(6078, 5029, 124, 88, '2025-05-18'),
(6079, 5030, 108, 91, '2025-03-23'),
(6080, 5031, 114, 92, '2025-04-04');

-- 

INSERT INTO Payments VALUES
(7001, 101, 499.99, '2025-01-20', 'Credit Card'),
(7002, 101, 699.99, '2025-02-01', 'PayPal'),
(7003, 101, 799.99, '2025-03-01', 'Debit Card'),
(7004, 102, 599.99, '2025-01-25', 'Credit Card'),
(7005, 102, 399.99, '2025-02-15', 'PayPal'),
(7006, 103, 499.99, '2025-02-05', 'Debit Card'),
(7007, 103, 449.99, '2025-03-01', 'Credit Card'),
(7008, 104, 649.99, '2025-02-10', 'PayPal'),
(7009, 104, 699.99, '2025-03-15', 'Credit Card'),
(7010, 105, 699.99, '2025-02-15', 'Debit Card'),
(7011, 105, 799.99, '2025-03-20', 'Credit Card'),
(7012, 105, 799.99, '2025-04-01', 'PayPal'),
(7013, 106, 549.99, '2025-02-20', 'Credit Card'),
(7014, 106, 599.99, '2025-03-15', 'Debit Card'),
(7015, 107, 599.99, '2025-02-25', 'PayPal'),
(7016, 107, 599.99, '2025-03-10', 'Credit Card'),
(7017, 108, 499.99, '2025-03-05', 'Debit Card'),
(7018, 108, 449.99, '2025-04-01', 'Credit Card'),
(7019, 109, 449.99, '2025-03-10', 'PayPal'),
(7020, 109, 349.99, '2025-04-05', 'Debit Card'),
(7021, 110, 649.99, '2025-03-15', 'Credit Card'),
(7022, 110, 749.99, '2025-04-10', 'PayPal'),
(7023, 111, 699.99, '2025-03-20', 'Debit Card'),
(7024, 111, 799.99, '2025-04-15', 'Credit Card'),
(7025, 111, 499.99, '2025-05-01', 'PayPal'),
(7026, 112, 549.99, '2025-03-25', 'Credit Card'),
(7027, 112, 399.99, '2025-04-20', 'Debit Card'),
(7028, 113, 499.99, '2025-04-05', 'PayPal'),
(7029, 113, 449.99, '2025-05-01', 'Credit Card'),
(7030, 114, 599.99, '2025-04-10', 'Debit Card'),
(7031, 114, 599.99, '2025-05-05', 'Credit Card'),
(7032, 115, 699.99, '2025-04-15', 'PayPal'),
(7033, 115, 799.99, '2025-05-10', 'Debit Card'),
(7034, 116, 649.99, '2025-04-20', 'Credit Card'),
(7035, 116, 699.99, '2025-05-15', 'PayPal'),
(7036, 117, 549.99, '2025-05-01', 'Debit Card'),
(7037, 117, 599.99, '2025-06-01', 'Credit Card'),
(7038, 118, 499.99, '2025-05-05', 'PayPal'),
(7039, 118, 449.99, '2025-06-05', 'Debit Card'),
(7040, 119, 699.99, '2025-05-10', 'Credit Card'),
(7041, 119, 349.99, '2025-06-10', 'PayPal'),
(7042, 120, 599.99, '2025-05-15', 'Debit Card'),
(7043, 120, 449.99, '2025-06-15', 'Credit Card'),
(7044, 121, 799.99, '2025-05-20', 'PayPal'),
(7045, 121, 749.99, '2025-06-20', 'Debit Card'),
(7046, 122, 549.99, '2025-06-01', 'Credit Card'),
(7047, 123, 449.99, '2025-06-05', 'PayPal'),
(7048, 124, 499.99, '2025-06-10', 'Debit Card'),
(7049, 125, 649.99, '2025-06-15', 'Credit Card'),
(7050, 125, 699.99, '2025-07-15', 'PayPal');

