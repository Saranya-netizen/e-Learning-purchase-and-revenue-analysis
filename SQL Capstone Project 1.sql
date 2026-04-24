-- Analyzing E-Learning Platform Purchases using MySQL--

CREATE DATABASE ELearning_db;
USE Elearning_db;

-- Table Learners--
CREATE TABLE Learners(
learner_id INT PRIMARY KEY,
Full_name VARCHAR(100),
Country VARCHAR(20));

-- Table Courses--
CREATE TABLE Courses(
Course_id INT PRIMARY KEY,
Course_name VARCHAR(100),
Category VARCHAR(30),
Unit_price DECIMAL(10,2));


-- Table Purchases--
CREATE TABLE purchases(
Purchase_id INT PRIMARY KEY,
Learner_id INT REFERENCES Learners,
Course_id INT REFERENCES Courses,
Quantity INT,
Purchase_date DATE);

-- Insert Sample Data for Learners
INSERT INTO learners VALUES 
(1, 'Alice Johnson', 'USA'),
(2, 'Raj Patel', 'India'),
(3, 'Sophia Chen', 'Canada'),
(4, 'Liam Smith', 'UK'),
(5, 'Maria Garcia', 'Spain');
SELECT* FROM Learners;
-- Insert Sample Data for Courses
INSERT INTO courses VALUES 
(101, 'Python for Beginners', 'Data Science', 49.99),
(102, 'Advanced SQL', 'Data Science', 59.99),
(103, 'Digital Marketing 101', 'Marketing', 39.99),
(104, 'UI/UX Design', 'Design', 45.00),
(105, 'Business Analytics', 'Business', 55.00);
SELECT* FROM Courses;
-- Insert Sample Data for Purchases
INSERT INTO purchases VALUES 
(501, 1, 101, 1, '2023-01-10'),
(502, 1, 103, 1, '2023-01-12'),
(503, 2, 102, 2, '2023-02-15'),
(504, 3, 101, 1, '2023-02-20'),
(505, 4, 104, 1, '2023-03-05'),
(506, 5, 102, 1, '2023-03-10'),
(507, 2, 104, 1, '2023-03-15'),
(508, 1, 102, 1, '2023-04-01');
SELECT* FROM purchases;

-- Data Exploration Using Joins--

USE elearning_db;
SELECT L.Full_name AS Learner_name,
C.Course_name,
C.Category,
p.Quantity,
P.Quantity * C.unit_Price  AS Total_amount,
p.purchase_date FROM Purchases p
INNER JOIN Learners l on p.learner_id = l.learner_id
INNER JOIN Courses C on  p.course_id = c. course_id
ORDER BY Total_amount DESC;

-- Analytical Queries --
-- Display each learner’s total spending (quantity × unit_price) along with their country.
SELECT full_name,country,
SUM(p.quantity * c.Unit_Price) AS Total_Spending FROM Learners l
INNER JOIN Purchases p ON l.learner_id = p.Learner_id
INNER JOIN Courses c ON p.course_id= c.course_id
GROUP BY l.Learner_id , l.Country ;

-- Find the top 3 most purchased courses based on total quantity sold.
SELECT c. Course_name,
SUM( P.Quantity) AS Total_Quantity_sold FROM Courses C 
JOIN PurchaseS p ON C.Course_id = p.Course_id
GROUP BY C.Course_id
ORDER BY Total_Quantity_sold DESC LIMIT 3;

-- Show each course category’s total revenue and the number of unique learners who purchased from that category
SELECT Category ,
sum(C.unit_price * P.Quantity) AS Total_revenue,
COUNT( DISTINCT p.learner_id) AS Unique_learners From courses C
LEFT JOIN Purchases p ON C.Course_Id = P. Course_id
GROUP BY C.Category;

-- List all learners who have purchased courses from more than one category.
SELECT full_name,
COUNT(DISTINCT C.category ) AS Category_count FROM learners l
JOIN purchases P ON L.learner_id = P.Learner_id
JOIN  Courses c ON P.Course_Id = c. Course_id
GROUP BY l.Learner_id ;

-- Identify courses that have not been purchased at all.

SELECT c.Course_name FROM Courses c 
LEFT JOIN purchases p ON C.Course_id = p.Course_id
Where P.Purchase_Id Is Null;








