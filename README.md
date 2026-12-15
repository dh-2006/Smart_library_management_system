# 📚 Smart Library Management System

A MySQL-based database project designed to manage library operations in a simple, organized, and efficient way. This system stores and manages information about books, authors, library members, and book borrowing transactions.

💻 [![View SQL Source Code](https://img.shields.io/badge/💻_View_SQL_Source_Code-green?style=for-the-badge)](https://github.com/dh-2006/Smart_library_management_system/blob/main/Library_management.sql)

---

## 📌 1. Project Overview

The **Smart Library Management System** is a database management project developed using MySQL. The main purpose of this project is to maintain library records digitally and make library operations easier to manage.

The system keeps records of books, authors, members, and borrowing transactions. It also helps track available book copies, borrowing dates, return dates, and fine amounts.

This project demonstrates how SQL can be used to create, manage, retrieve, and analyze data in a relational database.

## 🎯 2. Project Objectives

The main objectives of this project are:

- To store and manage book information.
- To maintain author details.
- To manage library member records.
- To record book borrowing and returning activities.
- To track available copies of books.
- To maintain transaction and fine records.
- To understand relationships between database tables.
- To perform different SQL operations using MySQL.

## 🗂️ 3. Database Structure

This project contains four main tables:

| Table Name | Description |
|---|---|
| **Authors** | Stores author ID, name, and email. |
| **Books** | Stores book title, author ID, category, ISBN, published date, price, and available copies. |
| **Members** | Stores member ID, name, email, phone number, and membership date. |
| **Transactions** | Stores borrowing details, return dates, due dates, and fine amounts. |

### 🔗 Table Relationships

- One author can have multiple books.
- One member can borrow multiple books.
- One book can appear in multiple transaction records.
- Foreign keys connect related tables and help maintain data consistency.

## 🛠️ 4. Technologies Used

- **MySQL:** Database management system.
- **SQL:** Used to create tables and perform database operations.
- **MySQL Workbench:** Used to write and execute SQL queries.

## 📚 5. SQL Concepts Covered

This project covers the following SQL concepts:

### Database Operations
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- SELECT

### SQL Conditions and Filtering
- WHERE
- HAVING
- LIMIT
- AND, OR, NOT

### Sorting and Grouping
- ORDER BY
- GROUP BY

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Keys and Constraints
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN using UNION

### Advanced SQL Concepts
- Subqueries
- Date and Time Functions
- String Functions
- Window Functions
- CASE Expressions

## 🚀 6. How to Run the Project

Follow these steps to execute the project:

1. Install **MySQL 8.0 or later** on your computer.
2. Open MySQL Workbench.
3. Connect to your MySQL Server.
4. Open the `Library_management.sql` file.
5. Execute the SQL script.
6. The database and required tables will be created.
7. Sample records will be inserted into the tables.
8. Run the queries to view and understand the results.

## 📁 7. Project Files

The project contains the following files:

```text
Smart_Library_Management_System/
│
├── Library_management.sql
│
└── README.md
```

- **Library_management.sql:** Contains database creation, table creation, sample data, and SQL queries.
- **README.md:** Contains project information, objectives, database structure, and execution instructions.

## 📝 8. Important Notes

- Sample data is included to test different SQL queries.
- The `due_date` column is included to help manage overdue book records.
- Primary keys and foreign keys are used to maintain relationships between tables.
- MySQL does not directly support FULL OUTER JOIN, so it is demonstrated using UNION with LEFT JOIN and RIGHT JOIN.
- Window functions require MySQL 8.0 or later.
- The inactive-member deletion query should be executed carefully because it can also delete related transaction records.
- Running the setup script again may reset the existing project tables and sample data.

## 🎓 9. Project Purpose

This project is developed as a student DBMS project to gain practical knowledge of MySQL and relational database management.

It provides hands-on experience with database design, table relationships, SQL queries, data manipulation, and data analysis.

## 👨‍💻 10. Conclusion

The Smart Library Management System demonstrates how a relational database can be used to organize and manage library information.

By completing this project, students can understand important SQL concepts and learn how database systems help manage real-world information efficiently.

---

⭐ **Thank you for visiting my repository!**



