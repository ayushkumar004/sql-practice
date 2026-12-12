# SQL Practice

A structured SQL practice repository covering database setup, CRUD operations, filtering, sorting, aggregation, and joins (basic to medium difficulty) for Computer Science students preparing for technical interviews.

## Repository Structure

```text
sql-practice/
├── README.md
├── .gitignore
├── 01-Basics/
│   ├── create_database.sql
│   ├── create_tables.sql
│   ├── insert_records.sql
│   ├── select_queries.sql
│   └── update_delete.sql
├── 02-Filtering-And-Sorting/
│   ├── where_conditions.sql
│   ├── order_by.sql
│   └── limit.sql
├── 03-Aggregate-Functions/
│   ├── count_sum_avg.sql
│   ├── group_by.sql
│   └── having.sql
└── 04-Joins/
    ├── inner_join.sql
    ├── left_join.sql
    ├── right_join.sql
    └── multiple_joins.sql
```

## Schema Overview

All queries operate on a consistent academic placement database:

- `departments(department_id, department_name, building)`
- `students(student_id, full_name, email, department_id, cgpa, graduation_year, city)`
- `courses(course_id, course_name, credits, department_id)`
- `enrollments(enrollment_id, student_id, course_id, semester, grade_points)`

## How to Run

### Option 1: MySQL / MariaDB
```bash
mysql -u root -p < 01-Basics/create_database.sql
mysql -u root -p placement_practice < 01-Basics/create_tables.sql
mysql -u root -p placement_practice < 01-Basics/insert_records.sql
mysql -u root -p placement_practice < 04-Joins/multiple_joins.sql
```

### Option 2: SQLite (3.39+)
Skip `01-Basics/create_database.sql` (SQLite uses a file database directly) and load the schema + seed data first:

```bash
sqlite3 practice.db ".read 01-Basics/create_tables.sql"
sqlite3 practice.db ".read 01-Basics/insert_records.sql"
sqlite3 practice.db ".read 04-Joins/inner_join.sql"
```

### Option 3: PostgreSQL
Create the database with `CREATE DATABASE placement_practice;`, connect to it (`\c placement_practice`), and run `create_tables.sql`, `insert_records.sql`, and any query file in order.

## Topic Progression

| Module | Concepts Covered | Difficulty |
| :--- | :--- | :--- |
| `01-Basics` | Database/table creation, primary & foreign keys, inserts, `SELECT`/`DISTINCT`, safe `UPDATE` & `DELETE` | Basic |
| `02-Filtering-And-Sorting` | `WHERE`, `AND`/`OR`, `BETWEEN`, `IN`, `LIKE`, `IS NULL`, multi-column `ORDER BY`, `LIMIT` & `OFFSET` | Basic → Easy |
| `03-Aggregate-Functions` | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` | Easy → Medium |
| `04-Joins` | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, multi-table joins with aggregation | Medium |
