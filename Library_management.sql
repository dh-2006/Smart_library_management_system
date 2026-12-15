-- =====================================================
-- SMART LIBRARY MANAGEMENT SYSTEM
-- Simple MySQL College Project
-- MySQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS smart_library_db;
USE smart_library_db;

-- Drop tables in child-to-parent order (for rerunning this project)
DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Authors;

-- =====================================================
-- PART 1: CREATE TABLES
-- =====================================================

CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150),
    author_id INT,
    category VARCHAR(50),
    isbn VARCHAR(30),
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT,
    CONSTRAINT author_relation FOREIGN KEY (author_id)
        REFERENCES Authors(author_id),
    CONSTRAINT price_check CHECK (price >= 0),
    CONSTRAINT copies_check CHECK (available_copies >= 0)
);

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE
);

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    due_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT member_relation FOREIGN KEY (member_id)
        REFERENCES Members(member_id),
    CONSTRAINT book_relation FOREIGN KEY (book_id)
        REFERENCES Books(book_id),
    CONSTRAINT fine_check CHECK (fine_amount >= 0)
);

-- =====================================================
-- PART 2: INSERT SAMPLE DATA
-- =====================================================

INSERT INTO Authors (name, email) VALUES
('R K Narayan', 'rkn@gmail.com'),
('J K Rowling', 'jk@gmail.com'),
('Chetan Bhagat', NULL),
('George Orwell', 'george@gmail.com'),
('A P J Abdul Kalam', 'apj@gmail.com'),
('Yuval Noah Harari', 'yuval@gmail.com');

INSERT INTO Books
(title, author_id, category, isbn, published_date, price, available_copies)
VALUES
('Malgudi Days', 1, 'Fiction', '1001', '1982-01-01', 320, 4),
('Harry Potter', 2, 'Fantasy', '1002', '1997-06-26', 650, 3),
('Five Point Someone', 3, 'Fiction', '1003', '2004-05-01', 280, 5),
('1984', 4, 'Science', '1004', '1949-06-08', 450, 0),
('Wings of Fire', 5, 'Biography', '1005', '1999-01-01', 390, 2),
('Sapiens', 6, 'Science', '1006', '2011-01-01', 720, 2),
('The Midnight Library', 1, 'Fiction', '1007', '2020-08-13', 550, 6),
('Atomic Habits', 6, 'Self Help', '1008', '2018-10-16', 499, 1),
('Psychology of Money', 3, 'Finance', '1009', '2020-09-08', 480, 4),
('New World', 5, 'Science', '1010', '2023-04-10', 850, 2);

INSERT INTO Members (name, email, phone_number, membership_date) VALUES
('Aarav Shah', 'aarav@gmail.com', '9876500001', '2021-05-10'),
('Diya Patel', 'diya@gmail.com', '9876500002', '2022-08-15'),
('Rahul Mehta', NULL, '9876500003', '2023-02-20'),
('Neha Desai', 'neha@gmail.com', '9876500004', '2024-01-05'),
('Kunal Joshi', 'kunal@gmail.com', '9876500005', '2020-11-11'),
('Mira Trivedi', 'mira@gmail.com', '9876500006', '2025-03-12');

INSERT INTO Transactions
(member_id, book_id, borrow_date, due_date, return_date, fine_amount)
VALUES
(1, 1, DATE_SUB(CURDATE(), INTERVAL 30 DAY), DATE_SUB(CURDATE(), INTERVAL 16 DAY), DATE_SUB(CURDATE(), INTERVAL 12 DAY), 30),
(1, 2, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 6 DAY), DATE_SUB(CURDATE(), INTERVAL 4 DAY), 0),
(1, 3, DATE_SUB(CURDATE(), INTERVAL 10 DAY), DATE_ADD(CURDATE(), INTERVAL 4 DAY), NULL, 0),
(2, 4, DATE_SUB(CURDATE(), INTERVAL 70 DAY), DATE_SUB(CURDATE(), INTERVAL 56 DAY), DATE_SUB(CURDATE(), INTERVAL 50 DAY), 60),
(2, 5, DATE_SUB(CURDATE(), INTERVAL 15 DAY), DATE_SUB(CURDATE(), INTERVAL 1 DAY), NULL, 0),
(3, 6, DATE_SUB(CURDATE(), INTERVAL 8 MONTH), DATE_SUB(CURDATE(), INTERVAL 8 MONTH) + INTERVAL 14 DAY, DATE_SUB(CURDATE(), INTERVAL 7 MONTH), 25),
(4, 7, DATE_SUB(CURDATE(), INTERVAL 45 DAY), DATE_SUB(CURDATE(), INTERVAL 31 DAY), DATE_SUB(CURDATE(), INTERVAL 29 DAY), 0),
(4, 8, DATE_SUB(CURDATE(), INTERVAL 5 DAY), DATE_ADD(CURDATE(), INTERVAL 9 DAY), NULL, 0),
(5, 9, DATE_SUB(CURDATE(), INTERVAL 14 MONTH), DATE_SUB(CURDATE(), INTERVAL 14 MONTH) + INTERVAL 14 DAY, DATE_SUB(CURDATE(), INTERVAL 13 MONTH), 40),
(6, 10, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), DATE_SUB(CURDATE(), INTERVAL 2 MONTH) + INTERVAL 14 DAY, DATE_SUB(CURDATE(), INTERVAL 2 MONTH) + INTERVAL 18 DAY, 20);

-- =====================================================
-- PART 3: CRUD OPERATIONS
-- =====================================================

-- Insert a new author
INSERT INTO Authors (name, email)
VALUES ('Test Author', 'testauthor@gmail.com');

-- Insert a new book
INSERT INTO Books
(title, author_id, category, isbn, published_date, price, available_copies)
VALUES ('Learning SQL', 1, 'Education', '2001', '2024-01-01', 300, 5);

-- Insert a new member
INSERT INTO Members (name, email, phone_number, membership_date)
VALUES ('Test Student', 'teststudent@gmail.com', '9999999999', CURDATE());

-- Update a book price
UPDATE Books SET price = 350 WHERE book_id = 1;

-- Borrow a book (example: member 1 borrows book 1)
START TRANSACTION;
INSERT INTO Transactions (member_id, book_id, borrow_date, due_date, fine_amount)
SELECT 1, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), 0
FROM Books
WHERE book_id = 1 AND available_copies > 0;
UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 1 AND available_copies > 0;
COMMIT;

-- Return a book (example: transaction 3)
-- The return_date IS NULL condition prevents returning it twice.
UPDATE Transactions
SET return_date = CURDATE()
WHERE transaction_id = 3 AND return_date IS NULL;

-- Increase copies only if a transaction was just returned
SET @returned_rows = ROW_COUNT();
UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 3 AND @returned_rows = 1;

-- Display books that are available
SELECT * FROM Books WHERE available_copies > 0;

-- =====================================================
-- PART 4: WHERE, HAVING AND LIMIT
-- =====================================================

-- Books published after 2015
SELECT * FROM Books WHERE published_date > '2015-12-31';

-- Five most expensive books
SELECT title, price FROM Books ORDER BY price DESC LIMIT 5;

-- Members who joined before 2022
SELECT * FROM Members WHERE membership_date < '2022-01-01';

-- Categories having more than one book
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
HAVING COUNT(*) > 1;

-- =====================================================
-- PART 5: AND, OR AND NOT
-- =====================================================

-- Science books costing less than 500
SELECT * FROM Books WHERE category = 'Science' AND price < 500;

-- Books which are not available
SELECT * FROM Books WHERE NOT (available_copies > 0);

-- Members who joined after 2020 OR borrowed more than 3 books
SELECT m.member_id, m.name
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name, m.membership_date
HAVING m.membership_date > '2020-12-31'
    OR COUNT(t.transaction_id) > 3;

-- Books in Fiction or Science category
SELECT * FROM Books WHERE category = 'Fiction' OR category = 'Science';

-- =====================================================
-- PART 6: ORDER BY AND GROUP BY
-- =====================================================

-- Books in alphabetical order
SELECT * FROM Books ORDER BY title ASC;

-- Number of books borrowed by each member
SELECT m.name, COUNT(t.transaction_id) AS total_borrowed
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;

-- Books grouped by category
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
ORDER BY category;

-- =====================================================
-- PART 7: AGGREGATE FUNCTIONS
-- =====================================================

-- Total books in each category
SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category;

-- Average book price
SELECT AVG(price) AS average_price FROM Books;

-- Highest book price
SELECT MAX(price) AS highest_price FROM Books;

-- Lowest book price
SELECT MIN(price) AS lowest_price FROM Books;

-- Total fines
SELECT SUM(fine_amount) AS total_fines FROM Transactions;

-- Most borrowed book
SELECT b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
LEFT JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

-- =====================================================
-- PART 8: JOINS
-- =====================================================

-- INNER JOIN: books with author names
SELECT b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a ON b.author_id = a.author_id;

-- LEFT JOIN: all members and their transactions
SELECT m.name, t.transaction_id, t.book_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id;

-- RIGHT JOIN: all books, including books never borrowed
SELECT b.title, t.transaction_id
FROM Transactions t
RIGHT JOIN Books b ON t.book_id = b.book_id;

-- FULL OUTER JOIN in MySQL using LEFT JOIN and UNION
SELECT m.member_id, m.name, t.transaction_id
FROM Members m
LEFT JOIN Transactions t ON m.member_id = t.member_id
UNION
SELECT m.member_id, m.name, t.transaction_id
FROM Members m
RIGHT JOIN Transactions t ON m.member_id = t.member_id;

-- =====================================================
-- PART 9: SUBQUERIES
-- =====================================================

-- Books borrowed by members who joined after 2022
SELECT * FROM Books
WHERE book_id IN (
    SELECT book_id
    FROM Transactions
    WHERE member_id IN (
        SELECT member_id FROM Members
        WHERE membership_date >= '2023-01-01'
    )
);

-- Most borrowed book (subquery)
SELECT b.title, COUNT(t.transaction_id) AS borrow_count
FROM Books b
JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(t.transaction_id) = (
    SELECT MAX(book_count)
    FROM (
        SELECT COUNT(*) AS book_count
        FROM Transactions
        GROUP BY book_id
    ) AS book_totals
);

-- Members who never borrowed a book
SELECT * FROM Members m
WHERE NOT EXISTS (
    SELECT 1 FROM Transactions t
    WHERE t.member_id = m.member_id
);

-- =====================================================
-- PART 10: DATE AND TIME FUNCTIONS
-- =====================================================

-- Count books by publication year
SELECT YEAR(published_date) AS publication_year, COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date);

-- Days between borrow date and return date
SELECT transaction_id, DATEDIFF(return_date, borrow_date) AS total_days
FROM Transactions
WHERE return_date IS NOT NULL;

-- Late return days
SELECT transaction_id, DATEDIFF(return_date, due_date) AS late_days
FROM Transactions
WHERE return_date IS NOT NULL AND return_date > due_date;

-- Show borrow date in DD-MM-YYYY format
SELECT transaction_id, DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_date
FROM Transactions;

-- Find overdue books that have not been returned
SELECT t.transaction_id, m.name AS member_name, b.title, t.due_date
FROM Transactions t
JOIN Members m ON t.member_id = m.member_id
JOIN Books b ON t.book_id = b.book_id
WHERE t.return_date IS NULL AND t.due_date < CURDATE();

-- =====================================================
-- PART 11: STRING FUNCTIONS
-- =====================================================

-- Convert book titles to uppercase
SELECT UPPER(title) AS uppercase_title FROM Books;

-- Remove extra spaces from author names
UPDATE Authors SET name = TRIM(name);

-- Replace missing author emails
UPDATE Authors
SET email = 'Not Provided'
WHERE email IS NULL OR TRIM(email) = '';

-- Replace missing member emails
UPDATE Members
SET email = 'Not Provided'
WHERE email IS NULL OR TRIM(email) = '';

-- =====================================================
-- PART 12: WINDOW FUNCTIONS (MySQL 8.0+)
-- =====================================================

-- Rank books by number of times borrowed
SELECT b.title,
       COUNT(t.transaction_id) AS borrow_count,
       RANK() OVER (ORDER BY COUNT(t.transaction_id) DESC) AS book_rank
FROM Books b
LEFT JOIN Transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title;

-- Cumulative borrowed books for each member
SELECT m.member_id, m.name, t.borrow_date,
       COUNT(*) OVER (
           PARTITION BY m.member_id
           ORDER BY t.borrow_date, t.transaction_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cumulative_borrowed
FROM Members m
JOIN Transactions t ON m.member_id = t.member_id;

-- Monthly borrowing count and moving average of the latest 3 available months
WITH monthly_books AS (
    SELECT DATE_FORMAT(borrow_date, '%Y-%m-01') AS borrow_month,
           COUNT(*) AS total_books
    FROM Transactions
    WHERE borrow_date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
    GROUP BY DATE_FORMAT(borrow_date, '%Y-%m-01')
)
SELECT borrow_month, total_books,
       ROUND(AVG(total_books) OVER (
           ORDER BY borrow_month
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ), 2) AS moving_average
FROM monthly_books
ORDER BY borrow_month;

-- =====================================================
-- PART 13: CASE EXPRESSIONS
-- =====================================================

-- Membership status based on borrowing in last 6 months
SELECT m.member_id, m.name,
       CASE
           WHEN EXISTS (
               SELECT 1 FROM Transactions t
               WHERE t.member_id = m.member_id
               AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
           ) THEN 'Active'
           ELSE 'Inactive'
       END AS membership_status
FROM Members m;

-- Book type based on publication year
SELECT title, published_date,
       CASE
           WHEN YEAR(published_date) > 2020 THEN 'New Arrival'
           WHEN YEAR(published_date) < 2000 THEN 'Classic'
           ELSE 'Regular'
       END AS book_type
FROM Books;

-- =====================================================
-- PART 14: DELETE MEMBERS WITH NO BORROW IN LAST YEAR
-- WARNING: This deletes their transaction history too.
-- Run this section only when you want to test deletion.
-- =====================================================

CREATE TEMPORARY TABLE inactive_members AS
SELECT m.member_id
FROM Members m
WHERE NOT EXISTS (
    SELECT 1
    FROM Transactions t
    WHERE t.member_id = m.member_id
      AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

DELETE FROM Transactions
WHERE member_id IN (SELECT member_id FROM inactive_members);

DELETE FROM Members
WHERE member_id IN (SELECT member_id FROM inactive_members);

DROP TEMPORARY TABLE inactive_members;

-- =====================================================
-- PART 15: EXTRA DISPLAY QUERIES
-- =====================================================

SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Transactions;

SELECT SUM(available_copies) AS total_available_copies
FROM Books;
