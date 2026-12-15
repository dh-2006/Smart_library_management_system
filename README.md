# Smart_Library_Management_System

A simple college-level MySQL project for managing a library's authors, books, members, and borrowing transactions.

## Source Code

💻 [![Open Source Code](https://img.shields.io/badge/💻_View_Source_Code-green?style=for-the-badge)](https://github.com/dh-2006/Smart_library_management_system/blob/main/Library_management.sql)

## Files
- `Library_management.sql` — database, tables, sample data, and project queries.
- `README.md` — project overview and instructions.

## Requirements
- MySQL 8.0 or later (window functions and enforced CHECK constraints are used).
- MySQL Workbench or another MySQL client.

## How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `Library_management.sql`.
3. Execute the script from top to bottom.
4. View the results of each SELECT query in the output/results panel.

The script creates and uses the database `smart_library_db`. It drops existing project tables before recreating them, so rerunning it resets the sample data.

## Database Tables
1. **Authors**: stores author ID, name, and email.
2. **Books**: stores book details and the author ID. `author_id` links to `Authors`.
3. **Members**: stores library member details.
4. **Transactions**: stores borrowing and return information. `member_id` links to `Members`, and `book_id` links to `Books`.

## Relationships
- One author can have many books.
- One member can have many transactions.
- One book can appear in many transactions.

## Project Topics Covered
- CREATE, INSERT, UPDATE, DELETE (CRUD)
- WHERE, HAVING, LIMIT
- AND, OR, NOT
- ORDER BY and GROUP BY
- COUNT, SUM, AVG, MAX, MIN
- Primary keys and foreign keys
- INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN using `UNION` (MySQL has no direct FULL OUTER JOIN syntax)
- Subqueries and NOT EXISTS
- Date and time functions
- String functions
- Window functions: RANK, cumulative count, moving average
- CASE expressions

## Note About `due_date`
The assignment's Transactions table does not list a `due_date` column. It is added here so the project can identify overdue books and calculate late-return days.

## Important
- The borrow/return examples are demonstrations. Change the sample IDs if you want to test with different records.
- The final inactive-member deletion section removes both those members and their transaction history to satisfy the foreign-key relationship. Run that section only when you intentionally want to test deletion.
- For a fresh run, execute the full script from the beginning.

