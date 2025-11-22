# QA SQL Portfolio


![SQL](https://img.shields.io/badge/language-SQL-orange.svg)
![Status](https://img.shields.io/badge/status-Active-green.svg)

Welcome to the **QA SQL Portfolio**! This repository demonstrates practical SQL skills tailored for Quality Assurance (QA) engineers. It covers everything from core SQL concepts to complex data validation tasks, simulating real-world scenarios used in software testing.

## Table of Contents

- [Purpose](#purpose)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Project Structure](#project-structure)
- [Dummy Data Schema](#dummy-data-schema)
- [Usage](#usage)


## Purpose

The goal of this project is to showcase:
- **SQL Proficiency**: Mastery of SELECT, JOINS, AGGREGATIONS, and more.
- **Data Validation**: Techniques to verify data integrity, consistency, and accuracy.
- **Debugging**: Using SQL to investigate bugs and confirm expected results.
- **Real-world Application**: Scenarios reflecting actual QA challenges.

## Prerequisites

To run the queries in this repository, you will need:
- A SQL database engine (MySQL, PostgreSQL, or SQLite recommended).
- A SQL client (e.g., DBeaver, MySQL Workbench, or command line).

## Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/yourusername/qa-sql-portfolio.git
    cd qa-sql-portfolio
    ```

2.  **Set up the database:**
    - Create a new database in your SQL engine.
    - Import the dummy data to initialize the tables and records.

    **Using Command Line (MySQL example):**
    ```bash
    mysql -u your_username -p your_database < dummy_data.sql
    ```

    **Using a SQL Client:**
    - Open `dummy_data.sql` in your client.
    - Execute the script to create tables and insert data.

## Project Structure

The repository is organized by SQL concepts and tasks:

| Directory | Description |
| :--- | :--- |
| `01_core_sql/` | Basics like SELECT, WHERE, filtering, and sorting. |
| `02_aggregation_grouping/` | GROUP BY, HAVING, and aggregate functions (COUNT, SUM, etc.). |
| `03_joins/` | Examples of INNER, LEFT, RIGHT, and FULL OUTER joins. |
| `04_functions/` | String, date, and numeric functions. |
| `05_crud_operations/` | INSERT, UPDATE, DELETE, and CREATE examples. |
| `06_qa_focused_validation_tasks/` | Advanced queries for finding duplicates, missing data, and integrity checks. |
| `dummy_data.sql` | The SQL script to generate the schema and populate it with test data. |

## Dummy Data Schema

The project uses a mock database schema representing a variety of domains (E-commerce, Education, Library) to provide diverse testing scenarios.

### Key Tables

- **`users` / `user_profiles`**: User account information and profile details.
- **`orders` / `order_items`**: Transactional data linking users to products.
- **`products` / `dishes` / `books`**: Catalog items with prices, weights, and other attributes.
- **`students` / `school_faculty`**: Educational records including personal info and grades.
- **`shipments`**: Logistics data tracking order status.
- **`subjects`**: Academic subjects.

### Entity Relationship Diagram (Conceptual)

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    ORDERS ||--o| SHIPMENTS : tracks
    STUDENTS }|--|{ SUBJECTS : studies
    SCHOOL_FACULTY ||--|{ SUBJECTS : teaches
```

## Usage

1.  **Navigate to a topic:** Go to any numbered directory (e.g., `01_core_sql`).
2.  **Run a query:** Open a `.sql` file and execute it against your database.
3.  **Analyze results:** Compare the output with expected results to validate the logic.

### Example: Finding Duplicates
To find duplicate emails in the users table (a common QA task), you might run:

```sql
SELECT email, COUNT(*)
FROM users
GROUP BY email
HAVING COUNT(*) > 1;
```
